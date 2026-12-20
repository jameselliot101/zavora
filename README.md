# Zavora — Practical Language Speaking Tutor

Zavora helps learners become confident in real conversations, starting with Bahasa Indonesia.

## Product strategy

**Start small. Build the foundations properly. Expand when the first learning experience works.**

The initial release focuses on beginner Indonesian for everyday life: greetings, ordering food, shopping, getting around, talking with neighbours, and household interactions. Speaking and listening are the primary outcomes.

The architecture is designed from day one to support additional languages through language packs, without building a large multi-language platform prematurely. The shared application core handles learning workflows; each language pack supplies its own curriculum, vocabulary, pronunciation guidance, speech locale, tutor context, and cultural usage notes.

See [Product and Architecture Principles](docs/architecture/product-and-architecture.md) for the strategy and boundaries, the [implementation roadmap](docs/roadmap/implementation-roadmap.md) for sequenced delivery, and [the Indonesian language pack](languages/id-ID/manifest.json) for the first language configuration. The reusable pack contract is defined in [language-pack.schema.json](schemas/language-pack.schema.json).

## Current MVP

- Responsive dashboard and lesson library.
- Six scenario-based beginner Indonesian lessons.
- Indonesian phrase audio using browser speech synthesis where an id-ID voice is installed.
- Speaking roleplay with contextual prompts, typed responses, hints, and browser speech recognition where supported.
- Phrasebook, lesson completion, and local progress tracking with localStorage.
- No API keys or backend required for the learning MVP. The Report an issue form is now present, but successful database submission requires the server-side `/api/issues` endpoint and PostgreSQL migration to be deployed.

## Run locally

Open index.html in a modern browser. For microphone speech recognition, use a browser that supports the Web Speech API (typically Chrome) and grant microphone permission; localhost or HTTPS is required by many browsers.

## Core learning loop

1. Hear useful target-language speech in context.
2. Understand meaning, pronunciation, and usage.
3. Speak a response aloud.
4. Receive accurate, constructive feedback.
5. Reuse the language in a new real-world situation.

## Delivery priorities

1. Stabilise the Indonesian learning foundations and language-pack boundaries.
2. Improve speech playback, microphone states, and listening practice.
3. Add spaced repetition based on actual recall performance.
4. Add a provider-neutral, server-side AI conversation tutor.
5. Evaluate dedicated pronunciation assessment rather than treating transcription as a pronunciation score.
6. Adapt lessons to demonstrated learner needs.
7. Test a second language pack only after Indonesian is genuinely useful.

## Issue reporting and quality improvement

The application shell includes a Report an issue form. Its server endpoint and PostgreSQL schema are specified in `docs/quality/continuous-improvement.md` and `db/migrations/001_issue_reporting.sql`; the migration has not yet been applied and the API endpoint has not yet been deployed. Until those backend components exist, submissions correctly report that they were not received rather than claiming success. AI-assisted triage and improvement proposals are also planned, not yet running.

## Current limitations

The current roleplay feedback is a lightweight prototype, not an AI language assessment. Browser speech recognition availability and Indonesian voice quality depend on the user's browser and operating system. A backend tutor integration and dedicated pronunciation assessment are future capabilities, not features currently delivered.

## Guiding rule

Do not compromise the quality of the first language in order to increase the number of supported languages. Build reusable foundations, then expand deliberately.