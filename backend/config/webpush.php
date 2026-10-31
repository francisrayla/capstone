<?php

// Web Push (alerts on a phone or browser that is not open). Make the keys once with `php artisan webpush:keys`
// and set the three values on the backend, queue and (for the public key) nowhere else. Without keys, push is off.
return [
    'public_key' => env('VAPID_PUBLIC_KEY'),
    'private_key' => env('VAPID_PRIVATE_KEY'),
    'subject' => env('VAPID_SUBJECT', 'mailto:' . env('MAIL_FROM_ADDRESS', 'admin@example.com')),
];
