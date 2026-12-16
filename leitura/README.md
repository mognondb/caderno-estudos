# Caderno de Leitura

Caderno pessoal para livros de ficção: estante, cronômetro de leitura, citações, personagens, resenhas, leitor de EPUB com marcações, importação dos destaques do Kindle e números do ano.

Usa o mesmo projeto do Supabase do Caderno de Estudos: mesmo login, mesma tabela `docs`. Os dados ficam em coleções próprias (prefixo `leitura_`) e as cópias automáticas numa subpasta `leitura`, então um caderno nunca mexe no outro.

```
ENDEREÇO
   https://mognondb.github.io/caderno-estudos/leitura/
   Publicado pelo GitHub Pages junto com o caderno de estudos (pasta leitura/ deste repositório).

PASTA DOS EPUB NO SUPABASE (uma vez só)
   Supabase › SQL Editor › New query › cole o conteúdo de leitura/supabase-leitura.sql › Run.
   Deve aparecer "Success. No rows returned".
   Sem esse passo tudo funciona, menos importar e ler EPUB.

PRIMEIRO ACESSO
   Mesmo login do Caderno de Estudos. Nos aparelhos em que você já entrou lá, abre direto.
   No celular: abra o endereço e use "Adicionar à tela inicial".

BOM SABER
- O GitHub Action "Manter Supabase ativo" do caderno-estudos já mantém o projeto acordado. Não precisa repetir aqui.
- EPUB: até 50 MB cada. Livros com DRM (comprados na Amazon, por exemplo) não abrem: só EPUB sem proteção.
- Kindle: Ajustes › Importar destaques do Kindle. Use o arquivo documents/My Clippings.txt do aparelho.
  Pode importar de novo quando quiser: o que já entrou não se repete.
- Backup: Ajustes › Backup. Uma cópia automática por semana na nuvem (guarda 8) e download em .json.
  Os arquivos EPUB não entram no backup: guarde os originais.
- Exportar caderno (.md): todas as citações, personagens e resenhas num arquivo de texto, por livro.
```

## Onde ficam os dados

| O quê | Onde |
|---|---|
| Livros, notas, sessões, marcações, ajustes | tabela `docs`, coleções `leitura_livros`, `leitura_notas`, `leitura_sessoes`, `leitura_marcas`, `leitura_config` |
| Arquivos EPUB | Storage › `livros` › `<seu id>/` |
| Cópias automáticas | Storage › `backups` › `<seu id>/leitura/` |
