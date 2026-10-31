<?php

namespace Tests\Feature;

use App\Models\LegalDocument;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Carbon;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

/** The Super Admin edits the Terms and Conditions and the Privacy Notice; the public pages and new acceptances follow. */
class EditableLegalDocumentsTest extends TestCase
{
    use RefreshDatabase;

    private User $admin;

    protected function setUp(): void
    {
        parent::setUp();
        $this->seed(\Database\Seeders\InternovaSeeder::class);
        $this->admin = User::whereHas('roles', fn ($q) => $q->where('name', 'super_admin'))->firstOrFail();
        Carbon::setTestNow(Carbon::parse('2026-10-29 02:30:12', 'UTC')); // 10:30 AM Manila
    }

    protected function tearDown(): void
    {
        Carbon::setTestNow();
        parent::tearDown();
    }

    private function text(string $extra = ''): string
    {
        return "# 1. About these terms\n\nInternova is a workspace for internships. " . str_repeat('Be honest and respectful. ', 12) . "\n\n# 2. Your account\n\n- Keep your password private.\n- Tell us if it was shared.\n{$extra}";
    }

    public function test_until_the_super_admin_edits_them_the_public_pages_use_the_built_in_text(): void
    {
        $res = $this->getJson('/api/legal')->assertOk();
        $this->assertNull($res->json('documents.terms'));
        $this->assertNull($res->json('documents.privacy'));
        $this->assertSame(config('internova.terms_version'), $res->json('terms_version'));
    }

    public function test_the_super_admin_saves_new_terms_and_the_public_endpoint_serves_them(): void
    {
        Sanctum::actingAs($this->admin);
        $this->putJson('/api/superadmin/legal/terms', ['content' => $this->text()])->assertOk()
            ->assertJsonPath('document.version', '2026-10-29.103012')
            ->assertJsonPath('document.updated_label', 'October 29, 2026');

        $public = $this->getJson('/api/legal')->assertOk();
        $this->assertSame('2026-10-29.103012', $public->json('terms_version'));
        $this->assertStringContainsString('# 2. Your account', $public->json('documents.terms.content'));
        $this->assertNull($public->json('documents.privacy'));
        $this->assertDatabaseHas('activity_logs', ['action' => 'Edited Terms and Conditions']);
    }

    public function test_the_next_person_to_agree_gets_the_new_version_stamped(): void
    {
        Sanctum::actingAs($this->admin);
        $this->putJson('/api/superadmin/legal/privacy', ['content' => $this->text()])->assertOk();

        $this->assertSame('2026-10-29.103012', LegalDocument::currentVersion());
    }

    public function test_a_saved_text_needs_sections_and_a_sensible_length(): void
    {
        Sanctum::actingAs($this->admin);
        $this->putJson('/api/superadmin/legal/terms', ['content' => 'too short'])->assertStatus(422)->assertJsonValidationErrors('content');
        $this->putJson('/api/superadmin/legal/terms', ['content' => str_repeat('No section titles here. ', 20)])->assertStatus(422)->assertJsonValidationErrors('content');
        $this->putJson('/api/superadmin/legal/terms', ['content' => str_repeat('a', 60001)])->assertStatus(422);
        $this->assertSame(0, LegalDocument::count());
    }

    public function test_saving_the_same_text_again_does_not_make_a_new_version(): void
    {
        Sanctum::actingAs($this->admin);
        $this->putJson('/api/superadmin/legal/terms', ['content' => $this->text()])->assertOk();
        Carbon::setTestNow(Carbon::parse('2026-10-30 02:00:00', 'UTC'));

        $this->putJson('/api/superadmin/legal/terms', ['content' => $this->text()])->assertOk()->assertJsonPath('message', 'Nothing changed.');
        $this->assertSame('2026-10-29.103012', LegalDocument::where('slug', 'terms')->value('version'));
    }

    public function test_the_super_admin_can_go_back_to_the_built_in_text(): void
    {
        Sanctum::actingAs($this->admin);
        $this->putJson('/api/superadmin/legal/terms', ['content' => $this->text()])->assertOk();
        $this->deleteJson('/api/superadmin/legal/terms')->assertOk();

        $this->assertNull($this->getJson('/api/legal')->json('documents.terms'));
        $this->assertSame(config('internova.terms_version'), $this->getJson('/api/legal')->json('terms_version'));
    }

    public function test_only_the_super_admin_can_edit_and_unknown_pages_do_not_exist(): void
    {
        foreach (['dean@internova.test', 'coordinator@internova.test', 'supervisor@internova.test', 'intern@internova.test'] as $email) {
            Sanctum::actingAs(User::where('email', $email)->firstOrFail());
            $this->putJson('/api/superadmin/legal/terms', ['content' => $this->text()])->assertForbidden();
            $this->getJson('/api/superadmin/legal')->assertForbidden();
        }
        $this->assertSame(0, LegalDocument::count());

        Sanctum::actingAs($this->admin);
        $this->putJson('/api/superadmin/legal/cookies', ['content' => $this->text()])->assertNotFound();
        $this->getJson('/api/superadmin/legal')->assertOk()->assertJsonCount(2, 'documents')->assertJsonPath('documents.0.custom', null);
    }
}
