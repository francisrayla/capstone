<?php

namespace App\Console\Commands;

use App\Services\WebPush;
use Illuminate\Console\Command;

class WebPushKeys extends Command
{
    protected $signature = 'webpush:keys';

    protected $description = 'Make a VAPID key pair for push notifications and print the .env lines (nothing is saved)';

    public function handle(): int
    {
        $keys = WebPush::generateKeys();
        $this->line('Add these to the environment of the backend and queue services, then restart them:');
        $this->newLine();
        $this->line('VAPID_PUBLIC_KEY=' . $keys['public']);
        $this->line('VAPID_PRIVATE_KEY=' . $keys['private']);
        $this->line('VAPID_SUBJECT=mailto:you@your-school-domain');
        $this->newLine();
        $this->warn('Keep the private key secret. A new pair makes every saved device subscription invalid.');

        return self::SUCCESS;
    }
}
