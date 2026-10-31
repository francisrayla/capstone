<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use RuntimeException;

/**
 * Web Push without a library: the message is encrypted for one browser subscription (RFC 8291, "aes128gcm" content
 * coding of RFC 8188) and the request is signed with the app's VAPID key (RFC 8292), then posted to the push service
 * the browser gave us. Needs only PHP's openssl. The keys come from `php artisan webpush:keys`; while they are not set,
 * push is simply off (enabled() is false) and nothing else in the app changes.
 */
class WebPush
{
    // DER prefix of a P-256 SubjectPublicKeyInfo and of an ECPrivateKey with an attached public key.
    private const SPKI_PREFIX = '3059301306072a8648ce3d020106082a8648ce3d030107034200';
    private const EC_PRIVATE_PREFIX = '30770201010420';
    private const EC_PRIVATE_MIDDLE = 'a00a06082a8648ce3d030107a144034200';

    public static function enabled(): bool
    {
        return self::publicKey() !== null && self::privatePem() !== null;
    }

    /** The application server key the browser subscribes with (base64url of the 65-byte public point). */
    public static function publicKey(): ?string
    {
        $key = config('webpush.public_key');

        return is_string($key) && $key !== '' ? $key : null;
    }

    private static function privatePem(): ?string
    {
        $b64 = config('webpush.private_key');
        $pem = is_string($b64) && $b64 !== '' ? base64_decode($b64, true) : false;

        return $pem !== false && str_contains($pem, 'PRIVATE KEY') ? $pem : null;
    }

    /** A fresh VAPID key pair: the private key as base64 of its PEM (fits one .env line) and the public key as base64url. */
    public static function generateKeys(): array
    {
        $key = openssl_pkey_new(['curve_name' => 'prime256v1', 'private_key_type' => OPENSSL_KEYTYPE_EC]);
        if (!$key) {
            throw new RuntimeException('Could not create a key: ' . openssl_error_string());
        }
        openssl_pkey_export($key, $pem);

        return ['private' => base64_encode($pem), 'public' => self::b64u(self::publicPoint($key))];
    }

    // ---- sending ------------------------------------------------------------------------------

    /**
     * Send one notification to one browser subscription.
     *
     * @return int the push service's HTTP status (201 = accepted, 404/410 = the subscription is gone)
     */
    public static function send(string $endpoint, string $p256dh, string $auth, array $payload, int $ttl = 86400): int
    {
        $body = self::encrypt(json_encode($payload, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES), self::unb64u($p256dh), self::unb64u($auth));

        $response = Http::timeout(10)->withHeaders(array_merge([
            'Content-Encoding' => 'aes128gcm',
            'TTL' => (string) $ttl,
            'Urgency' => 'normal',
        ], self::vapidHeader($endpoint)))->withBody($body, 'application/octet-stream')->post($endpoint);

        return $response->status();
    }

    /** The `Authorization` header that proves the message comes from this server (RFC 8292). */
    public static function vapidHeader(string $endpoint): array
    {
        $parts = parse_url($endpoint);
        $audience = ($parts['scheme'] ?? 'https') . '://' . ($parts['host'] ?? '') . (isset($parts['port']) ? ':' . $parts['port'] : '');
        $jwt = self::jwt(['typ' => 'JWT', 'alg' => 'ES256'], [
            'aud' => $audience,
            'exp' => time() + 12 * 3600,
            'sub' => (string) config('webpush.subject', 'mailto:admin@example.com'),
        ]);

        return ['Authorization' => 'vapid t=' . $jwt . ', k=' . self::publicKey()];
    }

    private static function jwt(array $header, array $claims): string
    {
        $pem = self::privatePem();
        if ($pem === null) {
            throw new RuntimeException('Web push keys are not set.');
        }
        $signingInput = self::b64u(json_encode($header)) . '.' . self::b64u(json_encode($claims));
        openssl_sign($signingInput, $der, $pem, OPENSSL_ALGO_SHA256);

        return $signingInput . '.' . self::b64u(self::derToRaw($der));
    }

    // ---- encryption (RFC 8291) ----------------------------------------------------------------

    /**
     * The request body for one subscription: salt, record size, the sender's public key, then the encrypted message.
     * `$senderKey` (an openssl EC key) and `$salt` exist only so a test can use the fixed values of the RFC.
     */
    public static function encrypt(string $payload, string $uaPublic, string $authSecret, $senderKey = null, ?string $salt = null): string
    {
        $senderKey ??= openssl_pkey_new(['curve_name' => 'prime256v1', 'private_key_type' => OPENSSL_KEYTYPE_EC]);
        $salt ??= random_bytes(16);
        $asPublic = self::publicPoint($senderKey);

        $secret = openssl_pkey_derive(self::publicKeyFromPoint($uaPublic), $senderKey, 32);
        if ($secret === false) {
            throw new RuntimeException('Key agreement failed: ' . openssl_error_string());
        }

        // IKM binds the message to both public keys and the subscription's auth secret.
        $ikm = hash_hkdf('sha256', $secret, 32, "WebPush: info\0" . $uaPublic . $asPublic, $authSecret);
        $cek = hash_hkdf('sha256', $ikm, 16, "Content-Encoding: aes128gcm\0", $salt);
        $nonce = hash_hkdf('sha256', $ikm, 12, "Content-Encoding: nonce\0", $salt);

        // One record: the message plus the 0x02 "last record" delimiter.
        $cipher = openssl_encrypt($payload . "\x02", 'aes-128-gcm', $cek, OPENSSL_RAW_DATA, $nonce, $tag, '', 16);

        return $salt . pack('N', 4096) . chr(strlen($asPublic)) . $asPublic . $cipher . $tag;
    }

    /** The inverse of encrypt(), used by the tests with the browser's private key. */
    public static function decrypt(string $body, $uaPrivateKey, string $uaPublic, string $authSecret): string
    {
        $salt = substr($body, 0, 16);
        $idLen = ord($body[20]);
        $asPublic = substr($body, 21, $idLen);
        $data = substr($body, 21 + $idLen);
        $cipher = substr($data, 0, -16);
        $tag = substr($data, -16);

        $secret = openssl_pkey_derive(self::publicKeyFromPoint($asPublic), $uaPrivateKey, 32);
        $ikm = hash_hkdf('sha256', $secret, 32, "WebPush: info\0" . $uaPublic . $asPublic, $authSecret);
        $cek = hash_hkdf('sha256', $ikm, 16, "Content-Encoding: aes128gcm\0", $salt);
        $nonce = hash_hkdf('sha256', $ikm, 12, "Content-Encoding: nonce\0", $salt);
        $plain = openssl_decrypt($cipher, 'aes-128-gcm', $cek, OPENSSL_RAW_DATA, $nonce, $tag);

        $end = $plain === false ? false : strrpos($plain, "\x02");

        return $end === false ? '' : substr($plain, 0, $end);
    }

    // ---- key plumbing -------------------------------------------------------------------------

    /** The uncompressed public point (04 || x || y) of an openssl EC key. */
    public static function publicPoint($key): string
    {
        $ec = openssl_pkey_get_details($key)['ec'];

        return "\x04" . str_pad($ec['x'], 32, "\0", STR_PAD_LEFT) . str_pad($ec['y'], 32, "\0", STR_PAD_LEFT);
    }

    /** An openssl public key from the 65-byte point a browser sends. */
    public static function publicKeyFromPoint(string $point)
    {
        if (strlen($point) !== 65 || $point[0] !== "\x04") {
            throw new RuntimeException('The subscription key is not a valid P-256 point.');
        }
        $der = hex2bin(self::SPKI_PREFIX) . $point;
        $pem = "-----BEGIN PUBLIC KEY-----\n" . chunk_split(base64_encode($der), 64, "\n") . "-----END PUBLIC KEY-----\n";

        return openssl_pkey_get_public($pem);
    }

    /** An openssl private key from the raw 32-byte scalar and its public point (used by the RFC test vector). */
    public static function privateKeyFromRaw(string $d, string $point)
    {
        $der = hex2bin(self::EC_PRIVATE_PREFIX) . $d . hex2bin(self::EC_PRIVATE_MIDDLE) . $point;
        $pem = "-----BEGIN EC PRIVATE KEY-----\n" . chunk_split(base64_encode($der), 64, "\n") . "-----END EC PRIVATE KEY-----\n";

        return openssl_pkey_get_private($pem);
    }

    /** DER (ASN.1) ECDSA signature -> the fixed 64-byte r||s form a JWT uses. */
    private static function derToRaw(string $der): string
    {
        $offset = 3; // 30 len 02 ...
        if (ord($der[1]) & 0x80) {
            $offset += ord($der[1]) & 0x7f;
        }
        $rLen = ord($der[$offset]);
        $r = substr($der, $offset + 1, $rLen);
        $offset += 1 + $rLen + 1;
        $sLen = ord($der[$offset]);
        $s = substr($der, $offset + 1, $sLen);

        return str_pad(ltrim($r, "\0"), 32, "\0", STR_PAD_LEFT) . str_pad(ltrim($s, "\0"), 32, "\0", STR_PAD_LEFT);
    }

    public static function b64u(string $raw): string
    {
        return rtrim(strtr(base64_encode($raw), '+/', '-_'), '=');
    }

    public static function unb64u(string $text): string
    {
        return (string) base64_decode(strtr($text, '-_', '+/') . str_repeat('=', (4 - strlen($text) % 4) % 4));
    }
}
