<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class LegalDocument extends Model
{
    public const SLUGS = ['terms', 'privacy'];

    protected $fillable = ['slug', 'content', 'version', 'updated_by'];

    public function editor()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }

    /**
     * The version a person accepts: the newest edit of either document, else the version of the text that ships with
     * the app (config internova.terms_version). Accepting stamps this on the account.
     */
    public static function currentVersion(): string
    {
        return static::query()->orderByDesc('updated_at')->orderByDesc('id')->value('version') ?? (string) config('internova.terms_version');
    }

    /** A new version string for an edit made now (Manila time), e.g. "2026-10-29.143012". */
    public static function newVersion(): string
    {
        return \App\Support\LocalTime::now()->format('Y-m-d.His');
    }

    /** The document as the public page and the editor need it. */
    public function present(): array
    {
        return [
            'slug' => $this->slug,
            'content' => $this->content,
            'version' => $this->version,
            'updated_at' => $this->updated_at?->toIso8601String(),
            'updated_label' => $this->updated_at?->local()?->format('F j, Y'),
            'updated_by' => $this->editor?->name,
        ];
    }
}
