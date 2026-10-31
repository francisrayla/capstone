<?php

namespace App\Jobs;

use App\Models\Notification;
use App\Models\PushSubscription;
use App\Services\WebPush;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;
use Throwable;

/**
 * Sends one in-app notification as a push alert to the devices of the people it is for. Queued, because a school can
 * have many people and each device is a separate request to its push service.
 */
class SendPushNotification implements ShouldQueue
{
    use Queueable;

    public int $tries = 2;

    public function __construct(private readonly int $notificationId)
    {
    }

    /** The subscriptions that should get this notification: one person, or everybody with that role in the school. */
    public static function subscriptionsFor(Notification $n)
    {
        return PushSubscription::query()->whereHas('user', function ($q) use ($n) {
            $q->where('status', 'active');
            if ($n->user_id) {
                $q->whereKey($n->user_id);

                return;
            }
            $q->whereHas('roles', fn ($r) => $r->where('name', $n->audience_role));
            if ($n->school_id) {
                $q->where('school_id', $n->school_id);
            }
        })->get();
    }

    public function handle(): void
    {
        $n = Notification::find($this->notificationId);
        if (!$n || !WebPush::enabled()) {
            return;
        }

        $payload = [
            'title' => Str::limit((string) $n->title, 80),
            'body' => Str::limit((string) $n->body, 140),
            'url' => $n->link ?: '/',
            'tag' => 'internova-' . $n->id,
        ];

        foreach (self::subscriptionsFor($n) as $sub) {
            try {
                $status = WebPush::send($sub->endpoint, $sub->p256dh, $sub->auth, $payload);
                if (in_array($status, [404, 410], true)) {
                    $sub->delete(); // the browser unsubscribed or the device is gone
                } elseif ($status >= 200 && $status < 300) {
                    $sub->forceFill(['last_used_at' => now()])->save();
                } else {
                    Log::warning('Push service refused a notification.', ['subscription_id' => $sub->id, 'status' => $status]);
                }
            } catch (Throwable $e) {
                Log::warning('Push notification failed.', ['subscription_id' => $sub->id, 'error' => $e->getMessage()]);
            }
        }
    }
}
