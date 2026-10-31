<?php

namespace Tests\Feature;

use App\Models\InternshipDeployment;
use App\Models\Task;
use App\Models\TaskEvaluation;
use App\Models\TaskProof;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Storage;
use Laravel\Sanctum\Sanctum;
use Tests\TestCase;

/**
 * What a supervisor gives with a task (long instructions, attachments, a deadline with a time) and how the files
 * of a task are named: pictures take the task title plus six random letters or digits.
 */
class TaskFilesAndDeadlineTest extends TestCase
{
    use RefreshDatabase;

    private User $sup;
    private User $intern;
    private InternshipDeployment $dep;

    protected function setUp(): void
    {
        parent::setUp();
        Storage::fake('public');
        $this->seed(\Database\Seeders\InternovaSeeder::class);
        $this->sup = User::where('email', 'supervisor@internova.test')->firstOrFail();
        $this->dep = InternshipDeployment::visibleToSupervisor($this->sup)->firstOrFail();
        $this->intern = User::findOrFail($this->dep->intern_id);
        Task::query()->delete();
        Carbon::setTestNow(Carbon::parse('2026-10-14 01:00:00', 'UTC')); // 9:00 AM Manila
    }

    protected function tearDown(): void
    {
        Carbon::setTestNow();
        parent::tearDown();
    }

    private function assign(array $extra = [])
    {
        Sanctum::actingAs($this->sup);

        return $this->post('/api/supervisor/tasks', ['title' => 'Update the inventory', 'priority' => 'medium', 'deployment_ids' => [$this->dep->id]] + $extra, ['Accept' => 'application/json']);
    }

    // ---- instructions and the deadline -----------------------------------------------------------

    public function test_the_instructions_can_be_long(): void
    {
        $this->assign(['description' => str_repeat('a', 5000)])->assertOk();
        $this->assign(['description' => str_repeat('a', 5001)])->assertStatus(422)->assertJsonValidationErrors('description');
    }

    public function test_a_deadline_has_a_date_and_a_time_that_every_screen_shows(): void
    {
        $id = $this->assign(['due_date' => '2026-10-20', 'due_time' => '17:30'])->assertOk()->json('id');

        $this->assertDatabaseHas('tasks', ['id' => $id, 'due_time' => '17:30:00']);
        Sanctum::actingAs($this->intern);
        $this->getJson("/api/intern/tasks/{$id}")->assertOk()
            ->assertJsonPath('task.due_time', '5:30 PM')
            ->assertJsonPath('task.due_time_raw', '17:30')
            ->assertJsonPath('task.due_at_label', 'Oct 20, 2026, 5:30 PM')
            ->assertJsonPath('task.assigned_at_label', 'Oct 14, 2026 9:00 AM');
    }

    public function test_a_time_needs_a_date(): void
    {
        $this->assign(['due_time' => '17:30'])->assertStatus(422)->assertJsonValidationErrors('due_time');
        $this->assertSame(0, Task::count());
    }

    public function test_a_time_that_already_passed_today_is_refused(): void
    {
        $this->assign(['due_date' => '2026-10-14', 'due_time' => '08:00'])->assertStatus(422)->assertJsonValidationErrors('due_time');
        $this->assign(['due_date' => '2026-10-14', 'due_time' => '17:00'])->assertOk();
    }

    public function test_the_supervisor_can_change_and_clear_the_time(): void
    {
        $id = $this->assign(['due_date' => '2026-10-20', 'due_time' => '17:30'])->assertOk()->json('id');

        $this->patchJson("/api/supervisor/tasks/{$id}", ['title' => 'Update the inventory', 'priority' => 'medium', 'due_date' => '2026-10-20', 'due_time' => '12:00'])
            ->assertOk()->assertJsonPath('changed', ['due_time']);
        $this->assertDatabaseHas('tasks', ['id' => $id, 'due_time' => '12:00:00']);

        // Clearing the date clears the time with it.
        $this->patchJson("/api/supervisor/tasks/{$id}", ['title' => 'Update the inventory', 'priority' => 'medium', 'due_date' => null])->assertOk();
        $this->assertNull(Task::findOrFail($id)->due_time);

        // An edit that does not mention the time keeps it.
        $this->patchJson("/api/supervisor/tasks/{$id}", ['title' => 'Update the inventory', 'priority' => 'medium', 'due_date' => '2026-10-25', 'due_time' => '09:00'])->assertOk();
        $this->patchJson("/api/supervisor/tasks/{$id}", ['title' => 'Update the inventory v2', 'priority' => 'medium'])->assertOk();
        $this->assertDatabaseHas('tasks', ['id' => $id, 'due_time' => '09:00:00']);
    }

    // ---- attachments from the supervisor ----------------------------------------------------------

    public function test_a_supervisor_attaches_files_when_assigning_and_the_intern_sees_them(): void
    {
        $id = $this->assign(['attachments' => [UploadedFile::fake()->image('layout.png'), UploadedFile::fake()->create('instructions.pdf', 40, 'application/pdf')]])
            ->assertOk()->json('id');

        $this->assertSame(2, TaskProof::where('task_id', $id)->where('kind', 'attachment')->count());
        $this->assertSame(0, TaskProof::where('task_id', $id)->where('kind', 'proof')->count());

        Sanctum::actingAs($this->intern);
        $task = $this->getJson("/api/intern/tasks/{$id}")->assertOk()->json('task');
        $this->assertCount(2, $task['attachments']);
        $this->assertCount(0, $task['proofs']);
        $names = collect($task['attachments'])->pluck('file_name');
        $this->assertTrue($names->contains('instructions.pdf'));
        $this->assertTrue($names->contains(fn ($n) => preg_match('/^update-the-inventory-[a-z0-9]{6}\.png$/', $n) === 1));
        foreach (TaskProof::where('task_id', $id)->get() as $file) {
            Storage::disk('public')->assertExists($file->file_path);
        }

        // The coordinator (read only) and the supervisor see them too.
        Sanctum::actingAs($this->sup);
        $this->getJson("/api/supervisor/tasks/{$id}")->assertOk()->assertJsonCount(2, 'task.attachments');
    }

    public function test_only_documents_and_pictures_can_be_attached(): void
    {
        $this->assign(['attachments' => [UploadedFile::fake()->create('virus.exe', 10, 'application/x-msdownload')]])
            ->assertStatus(422)->assertJsonValidationErrors('attachments.0');
        $this->assertSame(0, Task::count());
    }

    public function test_more_files_can_be_added_and_removed_until_the_task_is_rated(): void
    {
        $id = $this->assign()->assertOk()->json('id');

        $res = $this->post("/api/supervisor/tasks/{$id}/attachments", ['attachments' => [UploadedFile::fake()->create('template.docx', 20)]], ['Accept' => 'application/json'])
            ->assertOk()->assertJsonCount(1, 'attachments');
        $fileId = $res->json('attachments.0.id');
        $this->assertDatabaseHas('notifications', ['user_id' => $this->intern->id, 'type' => 'task_updated']);

        $this->deleteJson("/api/supervisor/task-attachments/{$fileId}")->assertOk()->assertJsonCount(0, 'attachments');
        $this->assertDatabaseMissing('task_proofs', ['id' => $fileId]);

        TaskEvaluation::create(['task_id' => $id, 'evaluator_id' => $this->sup->id, 'rating' => 9, 'comments' => 'ok', 'evaluated_at' => now(), 'status' => 'submitted']);
        $this->post("/api/supervisor/tasks/{$id}/attachments", ['attachments' => [UploadedFile::fake()->create('late.pdf', 10, 'application/pdf')]], ['Accept' => 'application/json'])
            ->assertStatus(422);
    }

    public function test_an_intern_cannot_attach_or_remove_supervisor_files(): void
    {
        $id = $this->assign(['attachments' => [UploadedFile::fake()->create('a.pdf', 10, 'application/pdf')]])->assertOk()->json('id');
        $fileId = TaskProof::where('task_id', $id)->value('id');

        Sanctum::actingAs($this->intern);
        $this->deleteJson("/api/supervisor/task-attachments/{$fileId}")->assertForbidden();
        $this->post("/api/supervisor/tasks/{$id}/attachments", ['attachments' => [UploadedFile::fake()->create('b.pdf', 10, 'application/pdf')]], ['Accept' => 'application/json'])->assertForbidden();
        $this->assertDatabaseHas('task_proofs', ['id' => $fileId]);
    }

    // ---- naming of the interns' files -------------------------------------------------------------

    public function test_a_proof_picture_is_renamed_after_the_task_title(): void
    {
        $id = $this->assign()->assertOk()->json('id');

        Sanctum::actingAs($this->intern);
        $this->post("/api/intern/tasks/{$id}/complete", ['proofs' => [UploadedFile::fake()->image('IMG_20261014_093011.png'), UploadedFile::fake()->create('notes.pdf', 10, 'application/pdf')]], ['Accept' => 'application/json'])->assertOk();

        $proofs = TaskProof::where('task_id', $id)->where('kind', 'proof')->get();
        $this->assertCount(2, $proofs);
        $picture = $proofs->first(fn ($p) => str_ends_with($p->file_name, '.png'));
        $this->assertMatchesRegularExpression('/^update-the-inventory-[a-z0-9]{6}\.png$/', $picture->file_name);
        $this->assertStringEndsWith($picture->file_name, $picture->file_path);
        Storage::disk('public')->assertExists($picture->file_path);
        // Documents keep the name they were uploaded with.
        $this->assertTrue($proofs->contains('file_name', 'notes.pdf'));
    }

    public function test_two_pictures_of_one_task_never_share_a_name(): void
    {
        $id = $this->assign()->assertOk()->json('id');

        Sanctum::actingAs($this->intern);
        $this->post("/api/intern/tasks/{$id}/complete", ['proofs' => [UploadedFile::fake()->image('a.png'), UploadedFile::fake()->image('b.png')]], ['Accept' => 'application/json'])->assertOk();

        $this->assertSame(2, TaskProof::where('task_id', $id)->pluck('file_name')->unique()->count());
    }

    public function test_a_very_short_or_symbol_only_title_still_gives_six_characters_or_more(): void
    {
        $this->assertGreaterThanOrEqual(6, strlen(preg_replace('/[^a-z0-9]/', '', \App\Support\TaskFiles::imageBaseName('A'))));
        $this->assertMatchesRegularExpression('/^task-[a-z0-9]{6}$/', \App\Support\TaskFiles::imageBaseName('???'));
        $this->assertLessThanOrEqual(47, strlen(\App\Support\TaskFiles::imageBaseName(str_repeat('long title ', 30))));
    }
}
