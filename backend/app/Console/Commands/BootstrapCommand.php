<?php

namespace App\Console\Commands;

use App\Models\Role;
use App\Models\SubscriptionPlan;
use App\Models\User;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;

/**
 * What a brand-new database needs before anyone can use it: the roles, the two plans and the first Super Admin.
 *
 * Safe to run on every deploy. A role or plan that already exists (by name) is left as it is, and the Super Admin
 * is only made while there is none. The Super Admin comes from the environment (SUPERADMIN_EMAIL and
 * SUPERADMIN_PASSWORD_HASH, optionally SUPERADMIN_NAME), so no account or password is kept in the code.
 */
class BootstrapCommand extends Command
{
    protected $signature = 'internova:bootstrap';

    protected $description = 'Add the roles, plans and first Super Admin that are missing';

    /** In this order, so a blank database gets the same role ids as before. */
    private const ROLES = [
        'super_admin' => 'System super administrator',
        'coordinator' => 'School coordinator — runs the day-to-day internship operations (companies, supervisors, interns); invited by the school Dean',
        'supervisor' => 'Company supervisor',
        'intern' => 'Student intern',
        'dean' => 'School dean / principal — owns the subscription and billing, edits school settings and invites the school coordinator',
    ];

    private const BASIC_FEATURES = [
        'GPS + Selfie Attendance', 'Task Management (Pending / Ongoing / Done)', 'Messaging & Group Chat',
        'Portfolio & Narrative Report', 'Basic Monitoring & Reports',
    ];

    public function handle(): int
    {
        foreach (self::ROLES as $name => $description) {
            if (!Role::where('name', $name)->exists()) {
                Role::forceCreate(['name' => $name, 'description' => $description]);
            }
        }

        if (!SubscriptionPlan::query()->exists()) {
            $this->plan('Basic', 'Core internship tracking for smaller programs.', 1500, [...self::BASIC_FEATURES, 'Formal Evaluations']);
            $this->plan('Premium', 'Full intern monitoring suite for growing programs.', 3500, [
                ...self::BASIC_FEATURES, 'Subtasks', 'Attachments', 'Task Comments', 'Per-task Rating + Comments', 'Formal Evaluations', 'AI Narrative Writing',
            ]);
        }

        $this->superAdmin();
        $this->info('Roles: ' . Role::count() . ', plans: ' . SubscriptionPlan::count() . '.');

        return self::SUCCESS;
    }

    private function plan(string $name, string $description, int $monthly, array $features): void
    {
        SubscriptionPlan::create([
            'name' => $name, 'description' => $description, 'monthly_price' => $monthly, 'yearly_price' => $monthly * 10,
            'features' => $features, 'is_active' => true,
        ]);
    }

    private function superAdmin(): void
    {
        $roleId = Role::where('name', 'super_admin')->value('id');
        if (User::where('role_id', $roleId)->exists()) {
            return;
        }

        $email = trim((string) getenv('SUPERADMIN_EMAIL'));
        $hash = trim((string) getenv('SUPERADMIN_PASSWORD_HASH'));
        if ($email === '' || (password_get_info($hash)['algoName'] ?? 'unknown') === 'unknown') {
            $this->warn('No Super Admin yet: set SUPERADMIN_EMAIL and SUPERADMIN_PASSWORD_HASH, then run this again.');

            return;
        }

        $name = trim((string) getenv('SUPERADMIN_NAME')) ?: 'Super Admin';
        [$first, $last] = array_pad(explode(' ', $name, 2), 2, '');

        // The query builder, so the password hash is stored as it is instead of being hashed a second time.
        DB::table('users')->insert([
            'name' => $name, 'first_name' => $first, 'last_name' => $last, 'email' => $email, 'password' => $hash,
            'role_id' => $roleId, 'status' => 'active', 'email_verified_at' => now(), 'created_at' => now(), 'updated_at' => now(),
        ]);
        $this->info('The Super Admin was created.');
    }
}
