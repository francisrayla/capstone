<?php

namespace Tests\Feature;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Mail;
use Symfony\Component\Mailer\Exception\TransportException;
use Tests\TestCase;

/** MAIL_MAILER=brevo sends over Brevo's HTTPS API with the sender the school set up. */
class BrevoMailTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();
        config(['mail.default' => 'brevo', 'mail.mailers.brevo.key' => 'test-key', 'mail.from' => ['address' => 'sender@example.com', 'name' => 'Internova']]);
    }

    public function test_an_email_goes_to_brevo_with_the_key_the_sender_and_the_recipient(): void
    {
        Http::fake(['api.brevo.com/*' => Http::response(['messageId' => '<1@brevo>'], 201)]);

        Mail::html('<p>Your code is <b>123456</b></p>', function ($m) {
            $m->to('dean@example.com', 'Diana Cruz')->subject('Verify your email');
        });

        Http::assertSent(function ($request) {
            return $request->url() === 'https://api.brevo.com/v3/smtp/email'
                && $request->hasHeader('api-key', 'test-key')
                && $request['sender']['email'] === 'sender@example.com'
                && $request['to'][0]['email'] === 'dean@example.com'
                && $request['to'][0]['name'] === 'Diana Cruz'
                && $request['subject'] === 'Verify your email'
                && str_contains($request['htmlContent'], '123456');
        });
    }

    public function test_a_refusal_from_brevo_is_an_error_that_never_shows_the_key(): void
    {
        Http::fake(['api.brevo.com/*' => Http::response(['code' => 'invalid_parameter', 'message' => 'Sender is not valid'], 400)]);

        try {
            Mail::html('<p>Hi</p>', fn ($m) => $m->to('dean@example.com')->subject('Hi'));
            $this->fail('A refused email must not look sent.');
        } catch (TransportException $e) {
            $this->assertStringContainsString('Sender is not valid', $e->getMessage());
            $this->assertStringNotContainsString('test-key', $e->getMessage());
        }
    }

    public function test_without_a_key_nothing_is_sent_and_the_reason_is_clear(): void
    {
        Http::fake();
        config(['mail.mailers.brevo.key' => null, 'services.brevo.key' => null]);

        $this->expectException(TransportException::class);
        $this->expectExceptionMessage('BREVO_API_KEY');
        Mail::html('<p>Hi</p>', fn ($m) => $m->to('dean@example.com')->subject('Hi'));
    }
}
