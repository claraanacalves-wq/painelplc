-- Painel PLC: tabela única de itens, protegida por lista de e-mails
create table if not exists public.allowed_emails (email text primary key);
create table if not exists public.items (
  col text not null,
  id text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (col, id)
);
alter table public.items enable row level security;
alter table public.allowed_emails enable row level security;

create or replace function public.is_member() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.allowed_emails where lower(email) = lower(auth.jwt()->>'email'))
$$;

drop policy if exists "membros leem" on public.items;
drop policy if exists "membros escrevem" on public.items;
create policy "membros leem" on public.items for select to authenticated using (public.is_member());
create policy "membros escrevem" on public.items for all to authenticated using (public.is_member()) with check (public.is_member());

revoke all on public.items from anon;
revoke all on public.allowed_emails from anon, authenticated;
grant select, insert, update, delete on public.items to authenticated;

do $$ begin
  alter publication supabase_realtime add table public.items;
exception when duplicate_object then null; end $$;

insert into public.items (col, id, data) values
('events','serra','{"name": "Bate e volta na Serra", "date": "2026-12-06", "salesOpen": "2026-11-10", "price": 385, "spots": 22, "sold": 0, "status": "Vendendo", "notes": "Van, passeio e comidas inclusos. Atualizar vendidas."}'::jsonb),
('events','reformer','{"name": "Reformer Day · Vitra Pilates", "date": "", "salesOpen": "", "price": null, "spots": null, "sold": 0, "status": "Vendendo", "notes": "Collab Vitra. Preencher data e vagas."}'::jsonb),
('events','desacelera','{"name": "Desacelera", "date": "2027-01-17", "salesOpen": "2026-12-20", "price": 115, "spots": null, "sold": 0, "status": "Planejando", "notes": "Valor aproximado. Confirmar data."}'::jsonb),
('events','motores','{"name": "Pilates entre Motores", "date": "", "salesOpen": "", "price": null, "spots": null, "sold": 0, "status": "Planejando", "notes": ""}'::jsonb),
('events','corrida','{"name": "Corrida das meninas", "date": "2027-03-08", "salesOpen": "2027-02-08", "price": null, "spots": null, "sold": 0, "status": "Planejando", "notes": "Dia da Mulher e 1 ano do club."}'::jsonb),
('partners','vitra','{"name": "Vitra Pilates", "kind": "Local", "contact": "", "stage": "Fechada", "deal": "Collab Reformer Day", "notes": ""}'::jsonb),
('partners','slim','{"name": "Slim Day", "kind": "Marca", "contact": "", "stage": "Fechada", "deal": "Vales para o kit", "notes": ""}'::jsonb),
('partners','mf','{"name": "MF Brand", "kind": "Marca", "contact": "@mayfernandesbrand", "stage": "Fechada", "deal": "15% off por 30 dias", "notes": ""}'::jsonb),
('partners','elaine','{"name": "Elaine Puzippe", "kind": "Profissional", "contact": "", "stage": "Fechada", "deal": "Limpeza de pele (prêmio da raspadinha)", "notes": ""}'::jsonb),
('goals','membros','{"name": "Meninas na comunidade", "current": 375, "target": 500, "unit": "meninas", "due": "2027-03-31"}'::jsonb),
('goals','eventos','{"name": "Eventos realizados no trimestre", "current": 0, "target": 3, "unit": "eventos", "due": "2027-03-31"}'::jsonb),
('goals','dividas','{"name": "Dívidas quitadas", "current": 0, "target": 100, "unit": "%", "due": "2027-03-31"}'::jsonb),
('tasks','t1','{"title": "Listar todas as dívidas com valor e vencimento", "owner": "As duas", "area": "Financeiro", "due": "2026-12-04", "done": false}'::jsonb),
('tasks','t2','{"title": "Fechar lista da van da Serra", "owner": "Ana Clara", "area": "Eventos", "due": "2026-12-04", "done": false}'::jsonb),
('tasks','t3','{"title": "Terminar envio das mensagens da Serra (lista da Mayara)", "owner": "Mayara", "area": "Comunidade", "due": "2026-12-03", "done": false}'::jsonb),
('tasks','t4','{"title": "Fechar financeiro da Serra", "owner": "Mayara", "area": "Financeiro", "due": "2026-12-09", "done": false}'::jsonb),
('tasks','t5','{"title": "Montar o media kit", "owner": "Ana Clara", "area": "Parcerias", "due": "2026-12-15", "done": false}'::jsonb),
('tasks','t6','{"title": "Abrir vendas do Desacelera no Sympla", "owner": "Ana Clara", "area": "Eventos", "due": "2026-12-20", "done": false}'::jsonb),
('tasks','t7','{"title": "Salvar prints do hate com data e perfil", "owner": "As duas", "area": "Marketing", "due": "2026-12-05", "done": false}'::jsonb)
on conflict (col, id) do nothing;
