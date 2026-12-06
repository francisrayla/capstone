<?php

namespace App\Mail;

use Illuminate\Support\Facades\Http;
use Symfony\Component\Mailer\Exception\TransportException;
use Symfony\Component\Mailer\SentMessage;
use Symfony\Component\Mailer\Transport\AbstractTransport;
use Symfony\Component\Mime\Address;
use Symfony\Component\Mime\Email;
use Symfony\Component\Mime\MessageConverter;

/**
 * Sends mail through Brevo's HTTPS API (POST /v3/smtp/email).
 *
 * Railway's Hobby plan blocks outbound SMTP, so the mail provider has to be an HTTP API. Brevo only asks that the
 * "from" address is a verified sender (a single address is enough; no own domain is needed).
 */
class BrevoTransport extends AbstractTransport
{
    private const ENDPOINT = 'https://api.brevo.com/v3/smtp/email';

    public function __construct(private readonly ?string $key)
    {
        parent::__construct();
    }

    protected function doSend(SentMessage $message): void
    {
        if (!$this->key) {
            throw new TransportException('Brevo is not set up: BREVO_API_KEY is empty.');
        }

        $response = Http::withHeaders(['api-key' => $this->key, 'accept' => 'application/json'])
            ->timeout(20)
            ->post(self::ENDPOINT, $this->payload(MessageConverter::toEmail($message->getOriginalMessage())));

        if ($response->failed()) {
            // Brevo's answer says what is wrong (unverified sender, bad key); the key itself is never part of it.
            throw new TransportException('Brevo refused the email (' . $response->status() . '): ' . mb_substr($response->body(), 0, 300));
        }
    }

    private function payload(Email $email): array
    {
        $sender = $email->getFrom()[0] ?? null;
        $payload = [
            'sender' => $this->person($sender),
            'to' => array_map($this->person(...), $email->getTo()),
            'subject' => (string) $email->getSubject(),
        ];

        if ($cc = $email->getCc()) {
            $payload['cc'] = array_map($this->person(...), $cc);
        }
        if ($bcc = $email->getBcc()) {
            $payload['bcc'] = array_map($this->person(...), $bcc);
        }
        if ($reply = $email->getReplyTo()[0] ?? null) {
            $payload['replyTo'] = $this->person($reply);
        }
        if (($html = $email->getHtmlBody()) !== null) {
            $payload['htmlContent'] = (string) $html;
        }
        if (($text = $email->getTextBody()) !== null) {
            $payload['textContent'] = (string) $text;
        }
        if ($email->getAttachments()) {
            $payload['attachment'] = array_map(fn ($part) => [
                'name' => $part->getFilename() ?: 'attachment',
                'content' => base64_encode($part->getBody()),
            ], $email->getAttachments());
        }

        return $payload;
    }

    private function person(?Address $address): array
    {
        if (!$address) {
            return ['email' => (string) config('mail.from.address')];
        }

        return array_filter(['email' => $address->getAddress(), 'name' => $address->getName() ?: null]);
    }

    public function __toString(): string
    {
        return 'brevo';
    }
}
