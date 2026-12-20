# Delivery Roadmap — Zavora

## Product objective

Build a small, dependable speaking tutor that helps a beginner use Indonesian in everyday conversations. Keep the application core language-neutral so future languages can be introduced as content/configuration packs.

## Existing MVP baseline

- Responsive learning dashboard.
- Six practical Indonesian lessons.
- Indonesian browser speech playback.
- Microphone capture through browser speech recognition where available.
- Real-life roleplay prompts.
- Phrasebook and local progress tracking.

The current roleplay response feedback is not an AI assessment. Browser speech recognition transcribes speech; it does not score pronunciation.

## Next implementation sequence

### Milestone 1 — Reliable learning foundations
- Load language identity and speech settings from the Indonesian language pack.
- Keep learning language separate from interface/explanation language.
- Add language IDs to lesson, phrase, scenario, and learner progress records.
- Add a validated content shape so future packs follow the same contract.
- Keep existing local progress compatible or provide a migration.

**Done when:** changing the selected language pack changes lesson content and speech locale without editing shared UI behaviour.

### Milestone 2 — Audio and speaking UX
- Detect speech recognition and synthesis support at runtime.
- Let the learner choose available Indonesian voices.
- Add normal and slow playback controls.
- Show clear states for listening, transcription, unsupported browser, and microphone permission failure.
- Keep transcription separate from pronunciation scoring.

**Done when:** learners can reliably hear a phrase, slow it down, speak it, and see the recognised words with clear capability messaging.

### Milestone 3 — Spaced repetition
- Track phrase exposure, successful recall, mistakes, and next review date per learner and learning language.
- Start with a simple SM-2-inspired scheduler or Leitner system; store review events locally.
- Add a short daily review queue and due/overdue indicators.
- Schedule phrases from actual practice, not merely page views.

**Done when:** phrases are scheduled for review based on recall performance and remain isolated by learning language.

### Milestone 4 — AI conversation tutor
- Add a small backend endpoint; never expose provider API keys in browser code.
- Define a provider-neutral tutor interface and structured response contract.
- Supply the selected language pack, learner level, conversation context, and recent error patterns to the tutor.
- Require target-language conversation, adaptive follow-up questions, constructive corrections, and English explanations when requested.
- Add request limits, timeout handling, privacy-conscious logging, and a configurable provider adapter.

**Done when:** the learner can hold an open-ended conversation, receive contextually accurate feedback, and continue naturally. A fixed prompt/response script does not count.

### Milestone 5 — Pronunciation assessment
- First establish a reliable speech capture and transcription baseline.
- Evaluate a dedicated pronunciation assessment service/model for Indonesian phoneme and word-level feedback.
- Return evidence-based word/segment feedback, confidence, and actionable practice.
- If only transcription is available, label it transcription—not pronunciation scoring.

**Done when:** feedback identifies specific pronunciation targets with validated quality, rather than guessing from transcript text.

### Milestone 6 — Adaptive curriculum
- Track recurring vocabulary, grammar, listening, and speaking difficulties.
- Recommend targeted exercises and revisit weak material.
- Adjust conversation complexity gradually to the learner's demonstrated ability.
- Keep recommendations explainable and allow the learner to choose another activity.

**Done when:** the next lesson and review queue respond to observed learner performance.

### Milestone 7 — Second-language architecture test
- Add a small second language pack only after Indonesian is useful and stable.
- Verify shared navigation, progress, speech adapters, review scheduling, and tutor orchestration work without language-specific branches in the core.
- Document any language-specific capabilities that need adapters.

**Done when:** adding the pack does not require duplicating the application core or corrupting Indonesian progress.

## Technical guardrails

- No API keys or secrets in client-side files.
- No premature microservices.
- Do not claim AI tutoring until a real model-backed conversation endpoint is connected.
- Do not claim pronunciation assessment from browser speech-to-text.
- Keep learner data keyed by learner and learning language.
- Prefer small, independently testable commits.


## Reliability and continuous improvement

Issue reporting and safe self-improvement are product requirements. See [Issue Reporting and Continuous Improvement](../quality/continuous-improvement.md).

### Stage 0 — Fault reporting foundation
- Add a persistent Report an issue action and accessible form.
- Define server-side POST /api/issues intake with validation, rate limiting, redaction, and explicit diagnostic consent.
- Store reports and separate AI proposals in PostgreSQL using db/migrations/001_issue_reporting.sql.
- Return a unique report reference only after the database confirms the write.

### Stage 0.5 — Quality operations
- Add a private triage queue, duplicate linking, status lifecycle, and audit trail.
- Add AI-assisted classification and clustering in proposal-only mode.
- Generate reproducible test cases and proposed code/content fixes.
- Require CI validation and human approval before production changes.

### Ongoing — Controlled self-improvement
- Turn confirmed issues into regression tests.
- Use privacy-preserving learner signals to improve review scheduling and lesson recommendations.
- Version tutor prompts, language packs, and assessment rules; evaluate before release.
- Monitor post-deployment outcomes and roll back regressions.
