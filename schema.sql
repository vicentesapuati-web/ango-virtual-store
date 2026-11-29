create table if not exists public.projects (
 id uuid primary key default gen_random_uuid(),
 title text not null check (char_length(title) between 2 and 80),
 category text not null check (category in ('Aplicativos','Jogos','Web apps','Sites','Ferramentas')),
 description text not null check (char_length(description) between 10 and 1500),
 url text not null, image_url text, video_url text,
 author_id uuid not null references auth.users(id) on delete cascade,
 author_name text, status text not null default 'pending' check(status in ('pending','approved','rejected')),
 created_at timestamptz not null default now()
);
alter table public.projects enable row level security;
create policy "Public reads approved projects" on public.projects for select using(status='approved');
create policy "Users submit pending projects" on public.projects for insert to authenticated with check(auth.uid()=author_id and status='pending');
create policy "Authors edit own pending projects" on public.projects for update to authenticated using(auth.uid()=author_id and status='pending') with check(auth.uid()=author_id and status='pending');
-- Não criar policy pública de aprovação. Aprovar manualmente no painel Supabase.
