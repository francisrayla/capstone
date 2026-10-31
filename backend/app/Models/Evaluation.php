<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Evaluation extends Model
{
    protected $fillable = ['deployment_id', 'evaluator_id', 'evaluation_date', 'overall_score', 'remarks', 'category_comments', 'status', 'edited_at', 'edited_by'];

    protected $casts = [
        'evaluation_date' => 'date',
        'category_comments' => 'array',
        'edited_at' => 'datetime',
    ];

    /**
     * An intern gets one evaluation per deployment. Older data can hold several, and then the
     * OFFICIAL one (the score on dashboards, the form at the end of the narrative report) is the
     * most recently dated, the newest id breaking a tie. Nothing else may pick "the latest" its own way.
     */
    public static function officialQuery(int $deploymentId)
    {
        return static::where('deployment_id', $deploymentId)->orderByDesc('evaluation_date')->orderByDesc('id');
    }

    public static function officialFor(int $deploymentId): ?self
    {
        return static::officialQuery($deploymentId)->first();
    }

    public function deployment()
    {
        return $this->belongsTo(InternshipDeployment::class, 'deployment_id');
    }

    /** An evaluation as the coordinator's and the Dean's lists show it (needs deployment.intern, evaluator, scores.criterion). */
    public function listPayload(): array
    {
        return [
            'id' => $this->id,
            'deployment_id' => $this->deployment_id,
            'intern_name' => trim("{$this->deployment?->intern?->first_name} {$this->deployment?->intern?->last_name}") ?: $this->deployment?->intern?->name,
            'evaluator_name' => $this->evaluator?->name,
            'evaluation_date' => $this->evaluation_date?->format('M d, Y'),
            'overall_score' => $this->overall_score,
            'remarks' => $this->remarks,
            'category_comments' => $this->category_comments ?? [],
            'status' => $this->status,
            'edited_at' => $this->edited_at?->local()?->format('M d, Y'),
            'scores' => $this->scores->map(fn (EvaluationScore $s) => [
                'criteria_id' => $s->criteria_id,
                'category' => $s->criterion?->category,
                'criterion_name' => $s->criterion?->name,
                'score' => $s->score,
                'max_score' => $s->criterion?->max_score,
                'remarks' => $s->remarks,
            ]),
        ];
    }

    public function evaluator()
    {
        return $this->belongsTo(User::class, 'evaluator_id');
    }

    public function editor()
    {
        return $this->belongsTo(User::class, 'edited_by');
    }

    public function scores()
    {
        return $this->hasMany(EvaluationScore::class, 'evaluation_id');
    }
}
