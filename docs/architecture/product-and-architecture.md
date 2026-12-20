# Product and Architecture Principles

## Product strategy: start narrow, build extensibly

The first product is a genuinely useful Indonesian speaking tutor. The initial release should stay small and reliable: teach a beginner to handle common everyday conversations, practise speaking, understand spoken Indonesian, and retain useful phrases.

Do not build a large multi-language platform before the Indonesian learning experience works well. Instead, establish clean language boundaries from the beginning so additional languages can be added through content and configuration rather than a rewrite.

## Product principles

1. Speaking is the primary outcome. Vocabulary, grammar, reading, and listening exist to improve real conversational ability.
2. Teach practical language in context, prioritising common situations and natural everyday usage.
3. Keep the first release focused on beginner Indonesian and a short, coherent learning path.
4. Prefer small, complete increments over broad unfinished feature sets.
5. Keep learner progress portable and associated with a specific language and course.
6. Be honest about feedback quality. Do not label basic speech recognition or phrase matching as pronunciation assessment or AI tutoring.

## Multilingual architecture from day one

Use a language-neutral application core with language-specific learning packs.

### Language-neutral core

The core owns reusable product behaviour: learner profiles and selected learning language; courses, units, lessons, exercises, sessions, and progress; conversation orchestration and tutor contracts; speech input/output interfaces and capability detection; vocabulary review and spaced-repetition scheduling; assessment result structures, analytics, accessibility, UI, and persistence.

The core must not contain Indonesian-specific assumptions, hard-coded phrases, language-specific grammar rules, or fixed speech voice identifiers.

### Language pack

Each supported language supplies its own data and capabilities: stable language identifier (BCP 47 tag where applicable), display and native names, locale, course and lesson content, objectives and progression, vocabulary and translations, example sentences, context and register, pronunciation guidance, audio assets, speech recognition locale, grammar explanations, feedback rules, conversation scenarios, tutor instructions, cultural/pragmatic notes, and labelled regional variants where useful.

Indonesian is the first language pack (id-ID). English is initially the interface/explanation language, not the language being learned. Keep learningLanguage and interfaceLanguage separate.

### Suggested conceptual structure

    src/
      app/                 # Shared application shell and routes
      core/
        learner/           # Profiles and preferences
        learning/          # Lessons, exercises, progress
        conversation/      # Tutor session contracts
        speech/            # Speech input/output adapters
        review/            # Vocabulary scheduling
      languages/
        id-ID/             # Indonesian language pack
          manifest
          courses/
          vocabulary/
          scenarios/
          feedback/
          audio/
      services/            # Persistence and AI provider adapters

This is a target structure, not a requirement to introduce a framework or refactor the current static MVP immediately. Keep the prototype simple until a real need justifies the next layer.

## Shared data contracts

Use explicit language identifiers on all language-dependent records. Conceptual records:

- Course: id, learningLanguage, level, title, units.
- Lesson: id, learningLanguage, objectives, content, exercises.
- Vocabulary item: id, learningLanguage, term, meaning, examples, audio.
- Conversation scenario: id, learningLanguage, context, tutorTurns, acceptableResponses.
- Learner progress: learnerId, learningLanguage, courseId, lessonId, status, reviewState.

Keep interface language, learning language, and any translation/bridge language as separate fields. Avoid using flags as language identifiers.

## AI tutor design

The conversation engine should be shared, while each language pack supplies tutor configuration and pedagogical context. The tutor should converse primarily in the target language at the learner's level; explain in the interface language when requested; correct constructively with a natural alternative and concise reason; distinguish genuine errors from acceptable regional or informal expressions; ask follow-up questions; and track recurring learner difficulties.

Keep model-provider integration behind an adapter. Do not tie lesson content or language rules to one AI provider.

## Speech design

Speech capabilities vary by browser, operating system, locale, and provider. Use adapters and capability checks rather than assuming every language has equivalent browser support.

Separate speech-to-text transcription, text-to-speech playback, and pronunciation evaluation. A transcription is not a pronunciation score. Real pronunciation assessment requires a dedicated evaluation method and should be introduced only when it can provide defensible, useful feedback.

## Delivery roadmap

### Phase 1 — Indonesian foundations
- Make the current Indonesian beginner lessons coherent and accurate.
- Establish language IDs and keep content separate from UI logic.
- Improve practical speaking and listening workflows.
- Track progress per learning language.
- Clearly expose browser speech support and limitations.

### Phase 2 — Strong Indonesian tutor
- Add AI-led open-ended roleplay and adaptive follow-up questions.
- Add useful correction with natural alternatives and explanations.
- Add review scheduling based on actual learner performance.
- Improve audio quality and listening comprehension.

### Phase 3 — Prepare language-pack tooling
- Define and validate a language-pack schema.
- Add content authoring and validation tools.
- Add a second language as an architecture test only after the Indonesian experience is solid.
- Confirm that adding a language does not require duplicating the application core.

### Phase 4 — Expand carefully
- Add languages based on learner demand and content/audio quality.
- Provide language-specific pedagogy and regional variants.
- Keep progress, vocabulary, and proficiency independent for each learning language.

## Non-goals for the initial release

- Launching many languages immediately.
- Building a complex enterprise content-management system.
- Claiming native-level pronunciation scoring without a validated assessment engine.
- Adding gamification that distracts from speaking practice.
- Premature microservices or infrastructure complexity.

## Architecture acceptance criteria

1. Indonesian content can be changed or expanded without changing shared UI components.
2. Every learning record is unambiguously associated with a learning language.
3. Speech locale and voice selection come from language configuration, not hard-coded shared code.
4. Tutor behaviour is reusable while language-specific instructions and examples are configurable.
5. A second language can be added as a pack without rewriting learner progress, lesson navigation, or conversation orchestration.

## Reliability, issue reporting, and controlled self-improvement

A persistent Report an issue action is part of the product shell. Reports are structured database records, not untracked messages or browser-only notes. The intake API validates and rate-limits submissions, redacts sensitive data, and writes to PostgreSQL. Diagnostic collection is minimal by default; additional diagnostics require explicit consent. Never collect microphone recordings or full tutor conversations by default.

AI quality automation may classify, deduplicate, cluster, propose reproductions, draft fixes, and generate regression tests. It must operate on untrusted report content in an isolated environment. AI-generated changes to application code, learning content, tutor prompts, assessment rules, or database migrations require automated validation and human approval before release. Production changes use protected Git workflows, staged rollout, monitoring, and rollback.

Self-improvement is measured: recurring faults become regression tests; learner performance signals may inform spaced repetition and lesson recommendations; tutor changes are evaluated against versioned quality sets; post-release metrics determine whether a change helped. Preserve audit records linking reports, proposals, validation, approvals, and deployments.
