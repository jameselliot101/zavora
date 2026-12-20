-- Zavora issue intake and AI-assisted quality improvement.
-- Apply with a trusted migration runner. Browser clients must never write directly
-- to these tables; submit reports through the authenticated/rate-limited API.
create table if not exists public.issue_reports (
 id uuid primary key default gen_random_uuid(),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 status text not null default 'new' check (status in ('new','triaged','needs_reproduction','confirmed','in_progress','resolved','wont_fix','duplicate')),
 category text not null check (category in ('bug','lesson_content','translation','audio','speech_recognition','tutor_feedback','performance','accessibility','other')),
 severity text not null default 'normal' check (severity in ('low','normal','high','critical')),
 title text not null check (char_length(title) between 5 and 160),
 description text not null check (char_length(description) between 10 and 5000),
 expected_result text check (char_length(expected_result) <= 2000),
 actual_result text check (char_length(actual_result) <= 2000),
 reproduction_steps text check (char_length(reproduction_steps) <= 3000),
 learning_language text not null default 'id-ID',
 app_version text,
 page_path text,
 browser_summary text,
 diagnostics jsonb not null default '{}'::jsonb,
 consent_to_diagnostics boolean not null default false,
 reporter_user_id uuid,
 dedupe_key text,
 duplicate_of uuid references public.issue_reports(id),
 resolution_summary text,
 resolved_at timestamptz
);
create index if not exists issue_reports_status_created_idx on public.issue_reports(status,created_at desc);
create index if not exists issue_reports_category_created_idx on public.issue_reports(category,created_at desc);
create index if not exists issue_reports_dedupe_key_idx on public.issue_reports(dedupe_key) where dedupe_key is not null;
create table if not exists public.improvement_proposals (
 id uuid primary key default gen_random_uuid(),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 issue_report_id uuid references public.issue_reports(id) on delete set null,
 proposal_type text not null check (proposal_type in ('code_fix','content_correction','tutor_prompt','curriculum_adjustment','test_addition','documentation')),
 status text not null default 'draft' check (status in ('draft','awaiting_review','approved','rejected','implemented','rolled_back')),
 summary text not null check (char_length(summary) between 5 and 500),
 rationale text,
 proposed_change jsonb not null default '{}'::jsonb,
 validation_results jsonb not null default '{}'::jsonb,
 reviewer text,
 reviewed_at timestamptz,
 source_issue_ids uuid[] not null default '{}',
 implementation_reference text
);
create index if not exists improvement_proposals_status_created_idx on public.improvement_proposals(status,created_at desc);
create index if not exists improvement_proposals_issue_idx on public.improvement_proposals(issue_report_id);
-- No direct client policies are intentionally created. The trusted API is the access boundary.
alter table public.issue_reports enable row level security;
alter table public.improvement_proposals enable row level security;
