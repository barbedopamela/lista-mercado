-- =====================================================================
-- Nossa Casa — A resolver: aba Tarefas (tarefas domésticas)
-- Rode este arquivo inteiro uma vez em: Supabase > SQL Editor > New query
-- =====================================================================

-- Tarefas usam a mesma tabela das pendências, só marcadas com tipo = 'tarefa'
alter table public.pendencias
  add column if not exists tipo text not null default 'pendencia'
  check (tipo in ('pendencia', 'tarefa'));

-- Categorias também ganham tipo: cada aba tem as suas
alter table public.categorias_resolver
  add column if not exists tipo text not null default 'pendencia'
  check (tipo in ('pendencia', 'tarefa'));

insert into public.categorias_resolver (nome, emoji, ordem, tipo)
select * from (values
  ('Cozinha', '🍳', 101, 'tarefa'),
  ('Banheiro', '🚿', 102, 'tarefa'),
  ('Roupas', '🧺', 103, 'tarefa'),
  ('Limpeza geral', '🧹', 104, 'tarefa'),
  ('Pets', '🐱', 105, 'tarefa'),
  ('Outros', '📌', 106, 'tarefa')
) as v(nome, emoji, ordem, tipo)
where not exists (select 1 from public.categorias_resolver where tipo = 'tarefa');
