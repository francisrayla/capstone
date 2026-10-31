<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\LegalDocument;
use App\Services\ActivityLogService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/** The Super Admin edits the Terms and Conditions and the Privacy Notice that /terms and /privacy show. */
class SuperadminLegalController extends Controller
{
    private const TITLES = ['terms' => 'Terms and Conditions', 'privacy' => 'Privacy Notice'];

    public function index(): JsonResponse
    {
        $docs = LegalDocument::with('editor')->get()->keyBy('slug');

        return response()->json([
            'documents' => collect(LegalDocument::SLUGS)->map(fn ($slug) => [
                'slug' => $slug,
                'title' => self::TITLES[$slug],
                // null until the Super Admin saves their own text: the page then shows the text that ships with the app.
                'custom' => $docs->get($slug)?->present(),
            ])->values(),
            'current_version' => LegalDocument::currentVersion(),
        ]);
    }

    public function update(Request $request, string $slug): JsonResponse
    {
        abort_unless(in_array($slug, LegalDocument::SLUGS, true), 404);
        $data = $request->validate([
            'content' => 'required|string|min:200|max:60000',
        ], [
            'content.min' => 'The text is too short to be a ' . self::TITLES[$slug] . '. Write at least a few paragraphs.',
            'content.max' => 'The text is too long (at most 60,000 characters).',
        ]);
        $content = trim(str_replace("\r\n", "\n", $data['content']));
        if (!preg_match('/^#\s+\S/m', $content)) {
            return response()->json(['success' => false, 'message' => 'Start each section with a line like "# 1. About these terms". The page is built from those titles.', 'errors' => ['content' => ['Add at least one section title that starts with "# ".']]], 422);
        }

        $existing = LegalDocument::where('slug', $slug)->first();
        if ($existing && $existing->content === $content) {
            return response()->json(['success' => true, 'message' => 'Nothing changed.', 'document' => $existing->present()]);
        }

        $doc = LegalDocument::updateOrCreate(['slug' => $slug], [
            'content' => $content,
            'version' => LegalDocument::newVersion(),
            'updated_by' => $request->user()->id,
        ]);
        $doc->touch(); // an unchanged-version edit still moves "latest" for currentVersion()

        ActivityLogService::record(
            module: 'Settings',
            action: 'Edited ' . self::TITLES[$slug],
            description: self::TITLES[$slug] . " updated (version {$doc->version}).",
            request: $request
        );

        return response()->json(['success' => true, 'message' => self::TITLES[$slug] . ' saved. People who sign up or accept an invitation from now on agree to this version.', 'document' => $doc->load('editor')->present()]);
    }

    /** Go back to the text that ships with the app. */
    public function reset(Request $request, string $slug): JsonResponse
    {
        abort_unless(in_array($slug, LegalDocument::SLUGS, true), 404);
        LegalDocument::where('slug', $slug)->delete();

        ActivityLogService::record(
            module: 'Settings',
            action: 'Reset ' . self::TITLES[$slug],
            description: self::TITLES[$slug] . ' went back to the built-in text.',
            request: $request
        );

        return response()->json(['success' => true, 'message' => 'Back to the built-in ' . self::TITLES[$slug] . '.']);
    }
}
