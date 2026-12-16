-- Caderno de Leitura: configuração no Supabase
-- Roda no MESMO projeto do Caderno de Estudos (a tabela docs e a pasta backups já existem).
-- Cole tudo isto em SQL Editor › New query e clique em Run.
-- Pode rodar mais de uma vez sem problema (inclusive se você já rodou uma versão anterior).

-- 1. Pasta privada para os arquivos dos livros: EPUB, PDF e Word (até 50 MB cada)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('livros', 'livros', false, 52428800, array[
  'application/epub+zip',
  'application/pdf',
  'application/vnd.openxmlformats-officedocument.wordprocessingml.document'])
on conflict (id) do update set
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "livros dono le" on storage.objects;
drop policy if exists "livros dono envia" on storage.objects;
drop policy if exists "livros dono apaga" on storage.objects;
create policy "livros dono le" on storage.objects for select to authenticated
  using (bucket_id = 'livros' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "livros dono envia" on storage.objects for insert to authenticated
  with check (bucket_id = 'livros' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "livros dono apaga" on storage.objects for delete to authenticated
  using (bucket_id = 'livros' and (storage.foldername(name))[1] = auth.uid()::text);

-- 2. Links de compartilhamento: cada link mostra as anotações de UM livro, só para leitura
create table if not exists public.leitura_partilhas (
  token text primary key,
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  livro_id text not null,
  opcoes jsonb not null default '{}'::jsonb,
  criado timestamptz not null default now()
);
alter table public.leitura_partilhas enable row level security;
drop policy if exists "partilha dono le" on public.leitura_partilhas;
drop policy if exists "partilha dono cria" on public.leitura_partilhas;
drop policy if exists "partilha dono altera" on public.leitura_partilhas;
drop policy if exists "partilha dono apaga" on public.leitura_partilhas;
create policy "partilha dono le" on public.leitura_partilhas for select to authenticated using (owner = auth.uid());
create policy "partilha dono cria" on public.leitura_partilhas for insert to authenticated with check (owner = auth.uid());
create policy "partilha dono altera" on public.leitura_partilhas for update to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
create policy "partilha dono apaga" on public.leitura_partilhas for delete to authenticated using (owner = auth.uid());

-- Quem tem o link lê só o que foi escolhido. Nada mais do banco fica visível.
create or replace function public.ler_partilha(t text)
returns jsonb language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'criado', p.criado,
    'opcoes', p.opcoes,
    'livro', (select jsonb_build_object(
                'titulo', d.data->'titulo', 'autor', d.data->'autor', 'genero', d.data->'genero',
                'serie', d.data->'serie', 'cor', d.data->'cor',
                'nota', case when (p.opcoes->>'nota') = 'true' then d.data->'nota' else null end)
              from public.docs d where d.owner = p.owner and d.col = 'leitura_livros' and d.id = p.livro_id),
    'notas', coalesce((select jsonb_agg(jsonb_build_object(
                'id', d.id, 'tipo', d.data->'tipo', 'titulo', d.data->'titulo', 'texto', d.data->'texto',
                'comentario', d.data->'comentario', 'pagina', d.data->'pagina', 'capitulo', d.data->'capitulo',
                'criado', d.data->'criado'))
              from public.docs d
              where d.owner = p.owner and d.col = 'leitura_notas' and d.data->>'livroId' = p.livro_id
                and coalesce(p.opcoes->'tipos', '[]'::jsonb) ? (d.data->>'tipo')), '[]'::jsonb))
  from public.leitura_partilhas p where p.token = t;
$$;
revoke all on function public.ler_partilha(text) from public;
grant execute on function public.ler_partilha(text) to anon, authenticated;
