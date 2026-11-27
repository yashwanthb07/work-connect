-- Suggested PostgreSQL/Supabase schema blueprint. Apply only after reviewing policies.
create extension if not exists pgcrypto;
create table if not exists users (
 id uuid primary key default gen_random_uuid(), phone varchar(10) unique not null,
 role text not null check (role in ('customer','worker','admin')), name text, email text,
 address text, city text, state text, pincode text, language text,
 registered boolean not null default false, created_at timestamptz not null default now()
);
create table if not exists worker_profiles (
 user_id uuid primary key references users(id) on delete cascade,
 worker_code text unique, professions text[] not null default '{}', skills text[] not null default '{}',
 experience integer default 0 check(experience >= 0), radius_km integer default 5,
 availability text not null default 'offline' check(availability in ('available','busy','offline')),
 description text, verified boolean not null default false
);
create table if not exists addresses (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references users(id) on delete cascade,
 label text, address text not null, city text, state text, pincode text, latitude numeric, longitude numeric
);
create table if not exists jobs (
 id text primary key, customer_id uuid not null references users(id), worker_id uuid references users(id),
 category text not null, work_type text, description text not null, address text not null,
 preferred_date date, preferred_time text, status text not null,
 estimate_min numeric, estimate_max numeric, quote_amount numeric, quote_status text,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index if not exists jobs_status_category_idx on jobs(status,category);
create index if not exists jobs_customer_idx on jobs(customer_id);
create index if not exists jobs_worker_idx on jobs(worker_id);
create table if not exists job_status_history (
 id uuid primary key default gen_random_uuid(), job_id text not null references jobs(id) on delete cascade,
 status text not null, changed_by uuid references users(id), notes text, created_at timestamptz not null default now()
);
create table if not exists additional_charges (
 id uuid primary key default gen_random_uuid(), job_id text not null references jobs(id) on delete cascade,
 description text not null, amount numeric not null check(amount>=0), status text not null default 'pending', created_at timestamptz not null default now()
);
create table if not exists payments (
 id uuid primary key default gen_random_uuid(), job_id text not null unique references jobs(id),
 customer_id uuid references users(id), worker_id uuid references users(id), amount numeric not null check(amount>=0),
 method text not null, status text not null, gateway_reference text, created_at timestamptz not null default now()
);
create table if not exists reviews (
 id uuid primary key default gen_random_uuid(), job_id text unique not null references jobs(id),
 customer_id uuid references users(id), worker_id uuid references users(id), stars integer not null check(stars between 1 and 5),
 review text, created_at timestamptz not null default now()
);
create table if not exists notifications (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references users(id), message text not null,
 read boolean not null default false, created_at timestamptz not null default now()
);
