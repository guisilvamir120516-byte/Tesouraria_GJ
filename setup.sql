-- Script de configuração do banco de dados da Tesouraria
-- Rode isso uma vez no SQL Editor do Supabase

create table tesouraria (
  id text primary key,
  dados jsonb not null,
  atualizado_em timestamptz default now()
);

-- Insere a linha única que vai guardar todos os dados do app
insert into tesouraria (id, dados) values ('grupo', '{"lancamentos": [], "ajustes": []}');

-- Habilita Row Level Security (necessário no Supabase)
alter table tesouraria enable row level security;

-- Permite que qualquer pessoa com a chave pública (anon key) leia os dados
create policy "Permitir leitura publica"
on tesouraria for select
using (true);

-- Permite que qualquer pessoa com a chave pública (anon key) atualize os dados
create policy "Permitir atualizacao publica"
on tesouraria for update
using (true);
