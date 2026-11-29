-- À coller dans Supabase > SQL Editor, puis « Run ». À exécuter une seule fois.

-- 1) Table unique : un enregistrement par document (devis, facture, avoir) + un pour les réglages
create table if not exists public.app_data (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id         text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

-- 2) Sécurité : chaque utilisateur ne voit et ne modifie QUE ses propres lignes
alter table public.app_data enable row level security;

create policy "app_data lecture"      on public.app_data for select using (auth.uid() = user_id);
create policy "app_data ajout"        on public.app_data for insert with check (auth.uid() = user_id);
create policy "app_data modification" on public.app_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "app_data suppression"  on public.app_data for delete using (auth.uid() = user_id);

-- 3) Dossier de stockage privé pour les PDF (un sous-dossier par utilisateur)
insert into storage.buckets (id, name, public) values ('pdfs', 'pdfs', false)
on conflict (id) do nothing;

create policy "pdfs lecture"      on storage.objects for select to authenticated
  using (bucket_id = 'pdfs' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "pdfs ajout"        on storage.objects for insert to authenticated
  with check (bucket_id = 'pdfs' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "pdfs modification" on storage.objects for update to authenticated
  using (bucket_id = 'pdfs' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'pdfs' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "pdfs suppression"  on storage.objects for delete to authenticated
  using (bucket_id = 'pdfs' and (storage.foldername(name))[1] = auth.uid()::text);
