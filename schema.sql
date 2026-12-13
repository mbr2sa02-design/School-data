-- BBB FY27 · FULL SETUP (run in Supabase → SQL Editor). Wipes bbb_ tables; keeps your login users.
drop table if exists bbb_students;
drop table if exists bbb_schools;
drop table if exists bbb_rc;
drop table if exists bbb_budget;

create table bbb_schools(id text primary key, name text, level text, plan jsonb);
create table bbb_rc(
  rc_id text primary key, name_km text, name_en text, sex text, dob date, age int,
  status text, village text, level text, grade int, mother text, father text);
create table bbb_students(
  id uuid primary key, school_id text, class text, name text, sex text, dob date,
  father text, mother text, village text, room text,
  rc_id text, cand_id text, match_status text, score int,
  received boolean default false, received_at timestamptz, note text);
create index bbb_students_school_idx on bbb_students(school_id);
create table bbb_budget(id text primary key, data jsonb);

grant usage on schema public to authenticated;
grant all on bbb_schools, bbb_rc, bbb_students, bbb_budget to authenticated;
grant all on bbb_schools, bbb_rc, bbb_students, bbb_budget to service_role;
do $$ declare t text; begin
 foreach t in array array['bbb_schools','bbb_rc','bbb_students','bbb_budget'] loop
  execute format('alter table %I enable row level security',t);
  execute format('create policy "auth all" on %I for all to authenticated using(true) with check(true)',t);
 end loop; end $$;

insert into storage.buckets(id,name,public) values('rosters','rosters',false) on conflict do nothing;
drop policy if exists "auth rosters" on storage.objects;
create policy "auth rosters" on storage.objects for all to authenticated
  using(bucket_id='rosters') with check(bucket_id='rosters');
