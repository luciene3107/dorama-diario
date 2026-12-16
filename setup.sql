-- Cole no Supabase: SQL Editor > New query > Run
create table doramas (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  id text not null,
  doc jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table doramas enable row level security;
create policy "so o dono acessa" on doramas for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
