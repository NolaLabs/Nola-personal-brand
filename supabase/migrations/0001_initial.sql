-- Initial schema for Nola Personal Brand OS
create extension if not exists pgcrypto;

create type content_status as enum (
  'captured','enriched','scored','selected','drafted','in_review',
  'approved','scheduled','published','measured','archived','rejected'
);

create type evidence_classification as enum (
  'public','internal_sanitized','confidential'
);

create table if not exists profiles (
  id uuid primary key default gen_random_uuid(),
  email text unique not null,
  display_name text not null,
  role text not null check (role in ('owner','editor','analyst','viewer')),
  created_at timestamptz not null default now()
);

create table if not exists ideas (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  observation text not null,
  source_type text,
  source_ref text,
  pillar text,
  score numeric,
  confidentiality_score int not null default 0 check (confidentiality_score between 0 and 10),
  status content_status not null default 'captured',
  created_by uuid references profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists evidence (
  id uuid primary key default gen_random_uuid(),
  claim text not null,
  classification evidence_classification not null,
  metric_value numeric,
  metric_unit text,
  period text,
  method text,
  limitations text,
  reidentification_risk int not null default 0 check (reidentification_risk between 0 and 10),
  public_use_approved boolean not null default false,
  approved_by uuid references profiles(id),
  approved_at timestamptz,
  revoked_at timestamptz,
  created_at timestamptz not null default now()
);

create table if not exists content_items (
  id uuid primary key default gen_random_uuid(),
  idea_id uuid references ideas(id),
  title text not null,
  thesis text not null,
  pillar text not null,
  platform text not null check (platform in ('instagram','linkedin','substack')),
  format text not null,
  status content_status not null default 'drafted',
  confidentiality_score int not null default 0 check (confidentiality_score between 0 and 10),
  final_copy text,
  asset_status text,
  approved_by uuid references profiles(id),
  approved_at timestamptz,
  scheduled_for timestamptz,
  published_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint approval_required check (
    status not in ('approved','scheduled','published','measured')
    or (approved_by is not null and approved_at is not null)
  )
);

create table if not exists content_versions (
  id uuid primary key default gen_random_uuid(),
  content_item_id uuid not null references content_items(id) on delete cascade,
  version int not null,
  body text not null,
  prompt_version text,
  model_provider text,
  model_name text,
  created_by uuid references profiles(id),
  created_at timestamptz not null default now(),
  unique(content_item_id, version)
);

create table if not exists content_evidence (
  content_item_id uuid references content_items(id) on delete cascade,
  evidence_id uuid references evidence(id),
  primary key (content_item_id, evidence_id)
);

create table if not exists approvals (
  id uuid primary key default gen_random_uuid(),
  content_item_id uuid not null references content_items(id) on delete cascade,
  decision text not null check (decision in ('approved','rejected','changes_requested')),
  notes text,
  decided_by uuid not null references profiles(id),
  decided_at timestamptz not null default now()
);

create table if not exists publications (
  id uuid primary key default gen_random_uuid(),
  content_item_id uuid not null references content_items(id),
  platform text not null,
  external_id text,
  external_url text,
  status text not null check (status in ('pending','dry_run','scheduled','published','failed','cancelled')),
  idempotency_key text unique not null,
  payload jsonb not null default '{}'::jsonb,
  error_message text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists metric_snapshots (
  id uuid primary key default gen_random_uuid(),
  publication_id uuid references publications(id),
  platform text not null,
  captured_at timestamptz not null,
  metrics jsonb not null,
  unique(publication_id, captured_at)
);

create table if not exists experiments (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  hypothesis text not null,
  variable text,
  control_value text,
  variant_value text,
  primary_metric text not null,
  status text not null check (status in ('planned','running','completed','cancelled')),
  decision text,
  created_at timestamptz not null default now(),
  completed_at timestamptz
);

create table if not exists audit_events (
  id uuid primary key default gen_random_uuid(),
  actor_id uuid references profiles(id),
  entity_type text not null,
  entity_id uuid not null,
  action text not null,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create or replace function prevent_unapproved_scheduling()
returns trigger
language plpgsql
as $$
begin
  if new.status in ('scheduled','published','measured')
     and (new.approved_by is null or new.approved_at is null) then
    raise exception 'Content must be approved before scheduling or publishing';
  end if;
  return new;
end;
$$;

drop trigger if exists trg_prevent_unapproved_scheduling on content_items;
create trigger trg_prevent_unapproved_scheduling
before insert or update on content_items
for each row execute function prevent_unapproved_scheduling();

alter table profiles enable row level security;
alter table ideas enable row level security;
alter table evidence enable row level security;
alter table content_items enable row level security;
alter table content_versions enable row level security;
alter table approvals enable row level security;
alter table publications enable row level security;
alter table metric_snapshots enable row level security;
alter table experiments enable row level security;
alter table audit_events enable row level security;

-- Codex must add policies tied to Supabase Auth claims and test them.
