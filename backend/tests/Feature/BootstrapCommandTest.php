<?php

namespace Tests\Feature;

use App\Models\Role;
use App\Models\SubscriptionPlan;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

/** A brand-new database gets its roles, plans and first Super Admin, and running it again changes nothing. */
class BootstrapCommandTest extends TestCase
{
    use RefreshDatabase;

    protected function tearDown(): void
    {
        foreach (['SUPERADMIN_EMAIL', 'SUPERADMIN_PASSWORD_HASH', 'SUPERADMIN_NAME'] as $key) {
            putenv($key);
        }
        parent::tearDown();
    }

    public function test_a_blank_database_gets_roles_plans_and_a_super_admin_who_can_sign_in(): void
    {
        putenv('SUPERADMIN_EMAIL=owner@example.com');
        putenv('SUPERADMIN_PASSWORD_HASH=' . Hash::make('Secret-pass-123'));
        putenv('SUPERADMIN_NAME=Francis Owner');

        $this->artisan('internova:bootstrap')->assertSuccessful();
        $this->artisan('internova:bootstrap')->assertSuccessful();

        $this->assertSame(['super_admin', 'coordinator', 'supervisor', 'intern', 'dean'], Role::orderBy('id')->pluck('name')->all());
        $this->assertSame(['Basic', 'Premium'], SubscriptionPlan::orderBy('id')->pluck('name')->all());
        $this->assertSame(1, User::count());
        $this->postJson('/api/auth/login', ['email' => 'owner@example.com', 'password' => 'Secret-pass-123'])
            ->assertOk();
    }

    public function test_without_the_environment_values_no_account_is_made(): void
    {
        $this->artisan('internova:bootstrap')->assertSuccessful();

        $this->assertSame(5, Role::count());
        $this->assertSame(0, User::count());
    }
}
