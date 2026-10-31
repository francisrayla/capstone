<?php

namespace App\Support;

use App\Models\Task;
use App\Models\TaskProof;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Str;

/**
 * Stores the files that belong to a task: the proofs an intern uploads and the attachments a supervisor adds.
 * A picture is saved under the task's title plus six random letters or digits (for example
 * "update-inventory-spreadsheet-k3f9x2.png"), so the files of a task are easy to tell apart and never collide.
 * Other files (PDF, Word, ...) keep the name they were uploaded with.
 */
class TaskFiles
{
    public const KIND_PROOF = 'proof';
    public const KIND_ATTACHMENT = 'attachment';
    public const IMAGE_EXTENSIONS = ['jpg', 'jpeg', 'png', 'webp', 'gif'];

    /** The name a picture of this task is saved under, without the extension. Always at least 6 letters or digits. */
    public static function imageBaseName(?string $title): string
    {
        $slug = Str::of(Str::slug((string) $title))->limit(40, '')->trim('-')->toString();

        return ($slug !== '' ? $slug : 'task') . '-' . Str::lower(Str::random(6));
    }

    public static function isImage(UploadedFile $file): bool
    {
        return in_array(strtolower($file->getClientOriginalExtension() ?: (string) $file->guessExtension()), self::IMAGE_EXTENSIONS, true);
    }

    /** Saves one file on the public disk and records it. `$subtaskId` files belong to the subtask's parent task title. */
    public static function store(UploadedFile $file, string $kind, ?int $taskId, ?int $subtaskId, int $uploaderId, ?string $title = null): TaskProof
    {
        $folder = ($kind === self::KIND_ATTACHMENT ? 'task-attachments' : 'task-proofs') . ($taskId ? "/task-{$taskId}" : "/subtask-{$subtaskId}");
        if ($title === null) {
            $title = $taskId
                ? Task::whereKey($taskId)->value('title')
                : Task::whereKey(\App\Models\Subtask::whereKey($subtaskId)->value('task_id'))->value('title');
        }

        if (self::isImage($file)) {
            $ext = strtolower($file->getClientOriginalExtension() ?: (string) $file->guessExtension() ?: 'jpg');
            $name = self::imageBaseName($title) . '.' . $ext;
            $path = $file->storeAs($folder, $name, 'public');
        } else {
            $name = $file->getClientOriginalName();
            $path = $file->store($folder, 'public');
        }

        return TaskProof::create([
            'task_id' => $taskId,
            'subtask_id' => $subtaskId,
            'uploaded_by' => $uploaderId,
            'kind' => $kind,
            'file_path' => $path,
            'file_name' => $name,
            'mime_type' => $file->getMimeType(),
            'size' => $file->getSize(),
        ]);
    }
}
