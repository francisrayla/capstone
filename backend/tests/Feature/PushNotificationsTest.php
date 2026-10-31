<?php

namespace Tests\Feature;

use App\Jobs\SendPushNotification;
use App\Models\Notification;
use App\Models\PushSubscription;
use App\Models\Role;
use App\Models\School;
use App\Models\User;
use App\Services\NotificationService;
use App\Services\WebPush;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Queue;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

/** Alerts on a phone or browser that is not open: who can turn them on, and who gets which notification. */
class PushNotificationsTest extends TestCase
{
    use RefreshDatabase;

    private User $intern;
    private User $coordinator;

    protected function setUp(): void
    {
        parent::setUp();
        config(['queue.default' => 'sync']); // the push job runs as soon as the notification is made
        $this->seed(\Database\Seeders\InternovaSeeder::class);
        $this->intern = User::where('email', 'intern@internova.test')->firstOrFail();
        $this->coordinator = User::where('email', 'coordinator@internova.test')->firstOrFail();
    }

    private function keysOn(): void
    {
        $keys = WebPush::generateKeys();
        config(['webpush.public_key' => $keys['public'], 'webpush.private_key' => $keys['private']]);
    }

    /** A device the way a browser describes it: an endpoint plus its own key and auth secret. */
    private function device(string $endpoint): array
    {
        $key = openssl_pkey_new(['curve_name' => 'prime256v1', 'private_key_type' => OPENSSL_KEYTYPE_EC]);

        return ['endpoint' => $endpoint, 'keys' => ['p256dh' => WebPush::b64u(WebPush::publicPoint($key)), 'auth' => WebPush::b64u(random_bytes(16))], '_key' => $key];
    }

    private function subscribe(User $user, array $device)
    {
        Sanctum::actingAs($user);

        return $this->postJson('/api/push/subscribe', ['endpoint' => $device['endpoint'], 'keys' => $device['keys']]);
    }

    public function test_push_is_off_until_the_server_has_keys(): void
    {
        Sanctum::actingAs($this->intern);
        $this->getJson('/api/push')->assertOk()->assertJson(['enabled' => false, 'public_key' => null, 'devices' => 0]);
        $this->subscribe($this->intern, $this->device('https://push.example.net/a'))->assertStatus(503);
        $this->assertSame(0, PushSubscription::count());
    }

    public function test_a_person_turns_alerts_on_and_off_for_their_device(): void
    {
        $this->keysOn();
        $d = $this->device('https://push.example.net/a');

        $this->subscribe($this->intern, $d)->assertOk();
        $this->assertDatabaseHas('push_subscriptions', ['user_id' => $this->intern->id, 'endpoint_hash' => PushSubscription::hashFor($d['endpoint'])]);
        $this->getJson('/api/push')->assertJson(['enabled' => true, 'devices' => 1])->assertJsonPath('public_key', config('webpush.public_key'));

        // Saving the same device again does not make a second row.
        $this->subscribe($this->intern, $d)->assertOk();
        $this->assertSame(1, PushSubscription::count());

        $this->deleteJson('/api/push/subscribe', ['endpoint' => $d['endpoint']])->assertOk();
        $this->assertSame(0, PushSubscription::count());
    }

    public function test_only_https_endpoints_and_complete_keys_are_accepted(): void
    {
        $this->keysOn();
        $d = $this->device('http://push.example.net/a');
        $this->subscribe($this->intern, $d)->assertStatus(422)->assertJsonValidationErrors('endpoint');

        Sanctum::actingAs($this->intern);
        $this->postJson('/api/push/subscribe', ['endpoint' => 'https://push.example.net/a', 'keys' => ['p256dh' => 'x']])->assertStatus(422);
        $this->postJson('/api/push/subscribe', [])->assertStatus(422);
    }

    public function test_a_device_belongs_to_whoever_signed_in_last_and_nobody_can_remove_another_persons_device(): void
    {
        $this->keysOn();
        $d = $this->device('https://push.example.net/shared');
        $this->subscribe($this->intern, $d)->assertOk();

        // Same browser, another person signs in: the alerts follow them, not the first person.
        $this->subscribe($this->coordinator, $d)->assertOk();
        $this->assertSame($this->coordinator->id, PushSubscription::firstOrFail()->user_id);

        Sanctum::actingAs($this->intern);
        $this->deleteJson('/api/push/subscribe', ['endpoint' => $d['endpoint']])->assertOk();
        $this->assertSame(1, PushSubscription::count());
    }

    public function test_guests_cannot_use_push(): void
    {
        $this->getJson('/api/push')->assertUnauthorized();
        $this->postJson('/api/push/subscribe', [])->assertUnauthorized();
    }

    // ---- who gets which notification --------------------------------------------------------------

    public function test_a_notification_is_queued_for_push_only_when_push_is_on_and_it_is_important(): void
    {
        Queue::fake();
        NotificationService::toUser('intern', $this->intern->id, $this->intern->school_id, 'x', 'No keys yet');
        Queue::assertNotPushed(SendPushNotification::class);

        $this->keysOn();
        NotificationService::toUser('intern', $this->intern->id, $this->intern->school_id, 'x', 'Quiet', null, null, false);
        Queue::assertNotPushed(SendPushNotification::class);

        NotificationService::toUser('intern', $this->intern->id, $this->intern->school_id, 'x', 'Loud');
        Queue::assertPushed(SendPushNotification::class, 1);
    }

    public function test_a_personal_notification_reaches_only_that_persons_devices(): void
    {
        $this->keysOn();
        Http::fake(['*' => Http::response('', 201)]);
        $mine = $this->device('https://push.example.net/mine');
        $theirs = $this->device('https://push.example.net/theirs');
        $this->subscribe($this->intern, $mine)->assertOk();
        $this->subscribe($this->coordinator, $theirs)->assertOk();

        $n = NotificationService::toUser('intern', $this->intern->id, $this->intern->school_id, 'task_evaluated', 'Your task was rated', '"Report" — 9/10', '/intern/tasks/5');

        Http::assertSentCount(1);
        Http::assertSent(function (Request $request) use ($mine) {
            $payload = json_decode(WebPush::decrypt($request->body(), $mine['_key'], WebPush::publicPoint($mine['_key']), WebPush::unb64u($mine['keys']['auth'])), true);

            return $request->url() === 'https://push.example.net/mine'
                && $payload['title'] === 'Your task was rated'
                && $payload['body'] === '"Report" — 9/10'
                && $payload['url'] === '/intern/tasks/5';
        });
    }

    public function test_a_role_notification_reaches_that_role_in_that_school_only(): void
    {
        $this->keysOn();
        Http::fake(['*' => Http::response('', 201)]);
        $this->subscribe($this->coordinator, $this->device('https://push.example.net/coord'))->assertOk();
        $this->subscribe($this->intern, $this->device('https://push.example.net/intern'))->assertOk();

        $other = School::create(['school_code' => 'OTHER-2', 'school_name' => 'Other College', 'address' => 'Cebu', 'contact_email' => 'o@o.test', 'contact_number' => '09170000009', 'status' => 'active']);
        $far = User::create([
            'name' => 'Far Coordinator', 'email' => 'farcoord@internova.test', 'password' => bcrypt('password'),
            'role_id' => Role::where('name', 'coordinator')->value('id'), 'school_id' => $other->id,
            'first_name' => 'Far', 'last_name' => 'Coordinator', 'status' => 'active', 'email_verified_at' => now(),
        ]);
        $this->subscribe($far, $this->device('https://push.example.net/far'))->assertOk();

        $n = NotificationService::toSchoolCoordinators($this->coordinator->school_id, 'x', 'Something for coordinators');

        Http::assertSentCount(1);
        Http::assertSent(fn (Request $r) => $r->url() === 'https://push.example.net/coord');
    }

    public function test_a_gone_device_is_forgotten_and_an_inactive_person_gets_nothing(): void
    {
        $this->keysOn();
        Http::fake(['push.example.net/gone' => Http::response('', 410)]);
        $this->subscribe($this->intern, $this->device('https://push.example.net/gone'))->assertOk();

        $n = NotificationService::toUser('intern', $this->intern->id, $this->intern->school_id, 'x', 'Hello');
        $this->assertSame(0, PushSubscription::count());

        Http::fake(['*' => Http::response('', 201)]);
        $this->subscribe($this->intern, $this->device('https://push.example.net/again'))->assertOk();
        $this->intern->update(['status' => 'inactive']);
        $n = NotificationService::toUser('intern', $this->intern->id, $this->intern->school_id, 'x', 'Hello again');
        Http::assertNothingSent();
    }

    public function test_a_failing_push_service_never_breaks_the_notification(): void
    {
        $this->keysOn();
        Http::fake(['*' => Http::response('', 500)]);
        $this->subscribe($this->intern, $this->device('https://push.example.net/down'))->assertOk();

        $n = NotificationService::toUser('intern', $this->intern->id, $this->intern->school_id, 'x', 'Hello');

        $this->assertSame(1, PushSubscription::count());
        $this->assertDatabaseHas('notifications', ['id' => $n->id, 'title' => 'Hello']);
        $this->assertInstanceOf(Notification::class, $n);
    }
}
