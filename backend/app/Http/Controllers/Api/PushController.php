<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\PushSubscription;
use App\Services\WebPush;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** A person turning alerts on or off for the phone or browser they are using. Always about the signed-in user. */
class PushController extends Controller
{
    public function show(Request $request): JsonResponse
    {
        return response()->json([
            'enabled' => WebPush::enabled(),
            'public_key' => WebPush::publicKey(),
            'devices' => PushSubscription::where('user_id', $request->user()->id)->count(),
        ]);
    }

    public function subscribe(Request $request): JsonResponse
    {
        if (!WebPush::enabled()) {
            return response()->json(['success' => false, 'message' => 'Push alerts are not set up on this server yet.'], 503);
        }
        $data = $request->validate([
            'endpoint' => 'required|url:https|max:2000',
            'keys.p256dh' => 'required|string|max:200',
            'keys.auth' => 'required|string|max:100',
        ]);

        // The same browser signing in as someone else takes the subscription over: it belongs to one person at a time.
        PushSubscription::updateOrCreate(
            ['endpoint_hash' => PushSubscription::hashFor($data['endpoint'])],
            [
                'user_id' => $request->user()->id,
                'endpoint' => $data['endpoint'],
                'p256dh' => $data['keys']['p256dh'],
                'auth' => $data['keys']['auth'],
                'user_agent' => substr((string) $request->userAgent(), 0, 255),
            ]
        );

        return response()->json(['success' => true, 'message' => 'Alerts are on for this device.']);
    }

    public function unsubscribe(Request $request): JsonResponse
    {
        $data = $request->validate(['endpoint' => 'required|string|max:2000']);
        PushSubscription::where('user_id', $request->user()->id)
            ->where('endpoint_hash', PushSubscription::hashFor($data['endpoint']))->delete();

        return response()->json(['success' => true, 'message' => 'Alerts are off for this device.']);
    }
}
