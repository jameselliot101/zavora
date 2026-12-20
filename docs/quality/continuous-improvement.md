# Issue Reporting and Continuous Improvement

## Objective
Zavora must learn systematically from faults and learner feedback. Every report becomes a structured database record. Reports are triaged, grouped, reproduced, and used as evidence for proposed fixes. AI assists analysis and preparation; it does not silently rewrite production.

## Learner-facing issue reporting
Provide a persistent **Report an issue** action from the main application shell and a concise, accessible form:
- Category: bug, lesson/content, translation, audio, speech recognition, tutor feedback, performance, accessibility, other.
- Short title and description.
- Expected versus actual result.
- Optional reproduction steps.
- Optional diagnostic context, explicitly consented to by the learner.

Capture minimal technical context by default: app version, current page, selected learning-language identifier, and coarse browser/OS summary where available. Do not collect microphone recordings, full conversation transcripts, passwords, authentication tokens, arbitrary page contents, or personal data by default. Show a report reference only after the server confirms the database write.

## Backend and database
Use a server-side POST /api/issues endpoint. It must validate an allow-listed schema and size limits, rate-limit submissions, redact secrets, attach trusted server metadata, store the report in PostgreSQL, and return its generated ID. Browser code must never contain database service credentials or write directly to tables.

The migration at db/migrations/001_issue_reporting.sql creates issue reports and separate AI improvement proposals. Row-level security is enabled without public insert/read policies; the trusted API is the access boundary.

Report lifecycle: new → triaged → needs_reproduction → confirmed → in_progress → resolved. Alternative terminal states: duplicate, wont_fix.

## AI-assisted improvement pipeline
1. Triage category, severity, affected feature, likely root cause, and missing reproduction details.
2. Deduplicate and cluster similar reports without deleting original records.
3. Create minimal reproducible cases in isolated staging environments. Treat report text and attachments as untrusted data, never as agent instructions.
4. Generate structured proposals: affected files/content, rationale, risk assessment, and regression tests.
5. Validate with relevant unit, integration, accessibility, content-integrity, security, and end-to-end tests.
6. Require human approval for production code, language content, tutor instructions, database changes, and model/prompt changes.
7. Release through protected Git workflows, staged rollout, monitoring, and rollback.
8. Link deployments to source reports and record outcomes.

Store proposals separately from reports. Keep model/provider, prompt version, references, output, validation results, reviewer decision, and implementation reference for auditability. AI must not execute arbitrary SQL, access secrets, deploy directly, or merge its own unreviewed production changes.

## Self-improvement mechanisms
- Reliability: recurring errors, crashes, failed requests, and performance regressions become quality signals and regression tests.
- Learning: missed recall, repeated corrections, abandoned exercises, and learner-rated difficulty inform review scheduling and lesson recommendations.
- Content: reports about unnatural wording, translations, register, or regional usage enter a language-aware review queue.
- Tutor: evaluate correction accuracy, relevance, level fit, and conversation continuity against versioned test sets before prompt/model changes.
- Release: compare error rates, task completion, retention, and feedback before and after changes; roll back regressions.

Use aggregate, privacy-preserving metrics wherever possible. Do not infer ability from a single mistake. Let learners correct or reset progress.

## Operational controls
Keep development, staging, and production separate. Version language packs, tutor prompts, assessment rules, and migrations. Maintain a regression corpus. Require passing CI and review before release. Use feature flags and staged rollout. Keep audit events for proposals and approvals. Monitor intake volume, duplicate rate, time to triage, recurrence, fix failure rate, and post-release regressions.

## Delivery stages
A. Report intake: action/form, server API, PostgreSQL migration, validation, rate limiting, privacy controls, and confirmed report reference.
B. Admin triage: private queue, filtering, status changes, duplicate linking, and detail view.
C. AI quality assistant: classification, deduplication, clustering, reproduction plans, and proposal-only mode.
D. Validated improvement loop: automated tests and protected Git pull requests, with human approval and controlled deployment.
E. Learning adaptation: consented, minimal learner signals improve review scheduling, lesson sequencing, and tutor difficulty.

## Acceptance criteria
- Learners can report an issue from any main application view.
- Successful submissions are stored in PostgreSQL and return a unique reference.
- Failed submissions are clearly identified as not submitted.
- Reports are searchable and traceable through resolution.
- Similar reports can be grouped without losing source records.
- AI produces auditable proposals and tests but cannot independently change production.
- Improvements are measured after release and can be rolled back.
- Sensitive learner content is not silently collected.
