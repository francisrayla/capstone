<?php

namespace Tests\Feature;

use App\Services\WebPush;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

/**
 * Push messages are encrypted and signed by hand (see WebPush), so they are checked against the worked example of
 * RFC 8291 appendix A, against a decrypt with the browser's private key, and against the VAPID signature.
 */
class WebPushTest extends TestCase
{
    private const RFC = [
        'plaintext' => 'When I grow up, I want to be a watermelon',
        'as_private' => 'yfWPiYE-n46HLnH0KqZOF1fJJU3MYrct3AELtAQ-oRw',
        'as_public' => 'BP4z9KsN6nGRTbVYI_c7VJSPQTBtkgcy27mlmlMoZIIgDll6e3vCYLocInmYWAmS6TlzAC8wEqKK6PBru3jl7A8',
        'ua_private' => 'q1dXpw3UpT5VOmu_cf_v6ih07Aems3njxI-JWgLcM94',
        'ua_public' => 'BCVxsr7N_eNgVRqvHtD0zTZsEc6-VV-JvLexhqUzORcxaOzi6-AYWXvTBHm4bjyPjs7Vd8pZGH6SRpkNtoIAiw4',
        'auth' => 'BTBZMqHH6r4Tts7J_aSIgg',
        'salt' => 'DGv6ra1nlYgDCS1FRnbzlw',
        'body' => 'DGv6ra1nlYgDCS1FRnbzlwAAEABBBP4z9KsN6nGRTbVYI_c7VJSPQTBtkgcy27mlmlMoZIIgDll6e3vCYLocInmYWAmS6TlzAC8wEqKK6PBru3jl7A_yl95bQpu6cVPTpK4Mqgkf1CXztLVBSt2Ks3oZwbuwXPXLWyouBWLVWGNWQexSgSxsj_Qulcy4a-fN',
    ];

    private function ecKey()
    {
        return openssl_pkey_new(['curve_name' => 'prime256v1', 'private_key_type' => OPENSSL_KEYTYPE_EC]);
    }

    public function test_the_message_matches_the_worked_example_of_rfc_8291(): void
    {
        $r = self::RFC;
        $senderKey = WebPush::privateKeyFromRaw(WebPush::unb64u($r['as_private']), WebPush::unb64u($r['as_public']));

        $body = WebPush::encrypt($r['plaintext'], WebPush::unb64u($r['ua_public']), WebPush::unb64u($r['auth']), $senderKey, WebPush::unb64u($r['salt']));

        $this->assertSame($r['body'], WebPush::b64u($body));
    }

    public function test_the_browser_can_read_what_was_sent(): void
    {
        $browser = $this->ecKey();
        $point = WebPush::publicPoint($browser);
        $auth = random_bytes(16);
        $message = json_encode(['title' => 'Task rated', 'body' => 'Maganda ang gawa mo 👍', 'url' => '/intern/tasks/5']);

        $body = WebPush::encrypt($message, $point, $auth);

        $this->assertSame($message, WebPush::decrypt($body, $browser, $point, $auth));
        // A different auth secret (another subscription) cannot read it.
        $this->assertSame('', WebPush::decrypt($body, $browser, $point, random_bytes(16)));
    }

    public function test_the_rfc_example_decrypts_with_the_browsers_private_key(): void
    {
        $r = self::RFC;
        $browser = WebPush::privateKeyFromRaw(WebPush::unb64u($r['ua_private']), WebPush::unb64u($r['ua_public']));

        $plain = WebPush::decrypt(WebPush::unb64u($r['body']), $browser, WebPush::unb64u($r['ua_public']), WebPush::unb64u($r['auth']));

        $this->assertSame($r['plaintext'], $plain);
    }

    public function test_keys_can_be_made_and_switch_push_on(): void
    {
        config(['webpush.public_key' => null, 'webpush.private_key' => null]);
        $this->assertFalse(WebPush::enabled());

        $keys = WebPush::generateKeys();
        config(['webpush.public_key' => $keys['public'], 'webpush.private_key' => $keys['private']]);

        $this->assertTrue(WebPush::enabled());
        $this->assertSame(65, strlen(WebPush::unb64u($keys['public'])));
    }

    public function test_the_vapid_signature_verifies_with_the_public_key(): void
    {
        $keys = WebPush::generateKeys();
        config(['webpush.public_key' => $keys['public'], 'webpush.private_key' => $keys['private'], 'webpush.subject' => 'mailto:test@example.com']);

        $header = WebPush::vapidHeader('https://push.example.net:8443/send/abc')['Authorization'];
        preg_match('/^vapid t=([\w-]+)\.([\w-]+)\.([\w-]+), k=([\w-]+)$/', $header, $m);
        $this->assertNotEmpty($m, $header);
        $this->assertSame($keys['public'], $m[4]);

        $claims = json_decode(WebPush::unb64u($m[2]), true);
        $this->assertSame('https://push.example.net:8443', $claims['aud']);
        $this->assertSame('mailto:test@example.com', $claims['sub']);
        $this->assertGreaterThan(time(), $claims['exp']);

        // ES256 signatures are r||s; openssl wants DER.
        $raw = WebPush::unb64u($m[3]);
        $this->assertSame(64, strlen($raw));
        $int = function (string $b) {
            $b = ltrim($b, "\0");
            if ($b === '' || (ord($b[0]) & 0x80)) {
                $b = "\0" . $b;
            }

            return "\x02" . chr(strlen($b)) . $b;
        };
        $inner = $int(substr($raw, 0, 32)) . $int(substr($raw, 32));
        $der = "\x30" . chr(strlen($inner)) . $inner;
        $ok = openssl_verify("{$m[1]}.{$m[2]}", $der, WebPush::publicKeyFromPoint(WebPush::unb64u($keys['public'])), OPENSSL_ALGO_SHA256);
        $this->assertSame(1, $ok);
    }

    public function test_send_posts_an_encrypted_signed_request_and_returns_the_status(): void
    {
        $keys = WebPush::generateKeys();
        config(['webpush.public_key' => $keys['public'], 'webpush.private_key' => $keys['private']]);
        $browser = $this->ecKey();
        $point = WebPush::publicPoint($browser);
        $auth = random_bytes(16);
        Http::fake(['push.example.net/*' => Http::response('', 201)]);

        $status = WebPush::send('https://push.example.net/send/abc', WebPush::b64u($point), WebPush::b64u($auth), ['title' => 'Hello', 'body' => 'World']);

        $this->assertSame(201, $status);
        Http::assertSent(function (Request $request) use ($browser, $point, $auth) {
            return $request->url() === 'https://push.example.net/send/abc'
                && $request->hasHeader('Content-Encoding', 'aes128gcm')
                && str_starts_with($request->header('Authorization')[0], 'vapid t=')
                && $request->hasHeader('TTL')
                && json_decode(WebPush::decrypt($request->body(), $browser, $point, $auth), true) === ['title' => 'Hello', 'body' => 'World'];
        });
    }
}
