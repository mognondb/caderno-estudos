-- Caderno de Leitura: pasta privada para os arquivos EPUB
-- Roda no MESMO projeto do Caderno de Estudos (a tabela docs e a pasta backups já existem).
-- Cole em SQL Editor › New query e clique em Run. Pode rodar mais de uma vez sem problema.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('livros', 'livros', false, 52428800, array['application/epub+zip'])
on conflict (id) do nothing;

drop policy if exists "livros dono le" on storage.objects;
drop policy if exists "livros dono envia" on storage.objects;
drop policy if exists "livros dono apaga" on storage.objects;
create policy "livros dono le" on storage.objects for select to authenticated
  using (bucket_id = 'livros' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "livros dono envia" on storage.objects for insert to authenticated
  with check (bucket_id = 'livros' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "livros dono apaga" on storage.objects for delete to authenticated
  using (bucket_id = 'livros' and (storage.foldername(name))[1] = auth.uid()::text);
