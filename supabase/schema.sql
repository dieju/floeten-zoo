-- Flöten-Zoo: Datenbank einrichten
-- Einmal im Supabase-Dashboard unter "SQL Editor" einfügen und auf "Run" klicken.
-- Das Skript kann gefahrlos mehrmals ausgeführt werden.

-- 1) Tabelle für die Kinder -------------------------------------------------
create table if not exists public.kids (
  id          text primary key,
  teacher_id  uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name        text not null check (char_length(name) between 1 and 30),
  animal      text not null default 'hase' check (char_length(animal) <= 20),
  points      integer not null default 0 check (points between 0 and 10000000),
  plays       integer not null default 0 check (plays >= 0),
  notes       jsonb not null default '{}'::jsonb check (jsonb_typeof(notes) = 'object'),
  memo        text not null default '' check (char_length(memo) <= 2000),
  code        text not null unique check (code ~ '^[2-9A-HJ-NP-Z]{8}$'),
  created     date,
  last        date,
  updated_at  timestamptz not null default now()
);

create index if not exists kids_teacher_idx on public.kids (teacher_id);

-- 2) Zugriffsschutz: Jede Lehrkraft sieht und ändert nur ihre eigenen Kinder ----
alter table public.kids enable row level security;

drop policy if exists "kids_select_own" on public.kids;
drop policy if exists "kids_insert_own" on public.kids;
drop policy if exists "kids_update_own" on public.kids;
drop policy if exists "kids_delete_own" on public.kids;

create policy "kids_select_own" on public.kids
  for select to authenticated using (teacher_id = (select auth.uid()));
create policy "kids_insert_own" on public.kids
  for insert to authenticated with check (teacher_id = (select auth.uid()));
create policy "kids_update_own" on public.kids
  for update to authenticated using (teacher_id = (select auth.uid()))
  with check (teacher_id = (select auth.uid()));
create policy "kids_delete_own" on public.kids
  for delete to authenticated using (teacher_id = (select auth.uid()));

-- Ohne Anmeldung (anon) gibt es keinen direkten Zugriff auf die Tabelle.
revoke all on public.kids from anon;
grant select, insert, update, delete on public.kids to authenticated;

-- updated_at bei jeder Änderung setzen
create or replace function public.kids_touch() returns trigger
language plpgsql set search_path = '' as $$
begin
  new.updated_at := now();
  return new;
end $$;

drop trigger if exists kids_touch on public.kids;
create trigger kids_touch before update on public.kids
  for each row execute function public.kids_touch();

-- 3) Zugang für Kinder zu Hause: nur mit ihrem 8-stelligen Zoo-Code ----------
-- Liefert genau das eine Kind zum Code (oder nichts).
create or replace function public.kid_by_code(p_code text)
returns json
language sql stable security definer set search_path = '' as $$
  select json_build_object(
    'id', k.id, 'name', k.name, 'animal', k.animal, 'points', k.points,
    'plays', k.plays, 'notes', k.notes, 'memo', k.memo, 'code', k.code,
    'created', k.created, 'last', k.last)
  from public.kids k
  where k.code = upper(regexp_replace(coalesce(p_code, ''), '[^A-Za-z0-9]', '', 'g'))
  limit 1;
$$;

-- Speichert Punkte und Lernstand des Kindes. Name, Tier und Notiz kann nur die Lehrkraft ändern.
create or replace function public.kid_save(p_code text, p_points integer, p_plays integer, p_notes jsonb, p_last date)
returns boolean
language plpgsql security definer set search_path = '' as $$
begin
  if p_points is null or p_points < 0 or p_points > 10000000
     or p_notes is null or jsonb_typeof(p_notes) <> 'object'
     or pg_column_size(p_notes) > 20000 then
    raise exception 'ungueltige Daten';
  end if;
  update public.kids
     set points = p_points,
         plays  = greatest(0, coalesce(p_plays, 0)),
         notes  = p_notes,
         last   = p_last
   where code = upper(regexp_replace(coalesce(p_code, ''), '[^A-Za-z0-9]', '', 'g'));
  return found;
end $$;

revoke all on function public.kid_by_code(text) from public;
revoke all on function public.kid_save(text, integer, integer, jsonb, date) from public;
grant execute on function public.kid_by_code(text) to anon, authenticated;
grant execute on function public.kid_save(text, integer, integer, jsonb, date) to anon, authenticated;
