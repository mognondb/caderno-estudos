# Caderno de Leitura

Caderno pessoal para livros de ficção: estante, cronômetro de leitura, citações, personagens, resenhas, leitor de EPUB, PDF e Word com marcações, links para compartilhar as anotações de um livro, importação dos destaques do Kindle e números do ano.

Usa o mesmo projeto do Supabase do Caderno de Estudos: mesmo login, mesma tabela `docs`. Os dados ficam em coleções próprias (prefixo `leitura_`) e as cópias automáticas numa subpasta `leitura`, então um caderno nunca mexe no outro.

```
ENDEREÇO
   https://mognondb.github.io/caderno-estudos/leitura/
   Publicado pelo GitHub Pages junto com o caderno de estudos (pasta leitura/ deste repositório).

PREPARAR O SUPABASE (uma vez só; se já rodou a versão antiga, rode de novo)
   Supabase › SQL Editor › New query › cole o conteúdo de leitura/supabase-leitura.sql › Run.
   Deve aparecer "Success. No rows returned".
   Isso cria a pasta privada dos arquivos (EPUB, PDF, Word) e a tabela dos links de compartilhamento.
   Sem esse passo tudo funciona, menos arquivos e links.

PRIMEIRO ACESSO
   Mesmo login do Caderno de Estudos. Nos aparelhos em que você já entrou lá, abre direto.
   No celular: abra o endereço e use "Adicionar à tela inicial".

BOM SABER
- O GitHub Action "Manter Supabase ativo" do caderno-estudos já mantém o projeto acordado. Não precisa repetir aqui.
- Arquivos: EPUB, PDF e Word (.docx), até 50 MB cada. Livros com DRM (comprados na Amazon, por exemplo) não abrem.
  PDF escaneado (só imagem) não tem texto para ler. Word antigo (.doc) precisa ser salvo como .docx antes.
  PDF e Word são convertidos em texto no próprio aparelho na primeira vez; depois abrem rápido.
- Compartilhar: na página do livro, "Compartilhar". Você escolhe o que mostrar (citações, personagens,
  anotações, resenha, sua nota) e manda o link. Quem recebe vê só aquele livro, sem login e sem poder editar.
  O link acompanha o que você anotar depois e para de funcionar quando você toca em "Desligar".
  "Enviar como texto" manda tudo como mensagem (WhatsApp, e-mail), sem link.
  Opção "O livro inteiro no leitor": quem recebe lê o texto do livro com as suas marcações coloridas
  e, tocando num trecho, vê a sua nota. Só aquele arquivo fica acessível, e só enquanto o link estiver ligado.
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
| Arquivos (EPUB, PDF, Word) | Storage › `livros` › `<seu id>/` |
| Links de compartilhamento | tabela `leitura_partilhas` (leitura pública só pela função `ler_partilha`) |
| Cópias automáticas | Storage › `backups` › `<seu id>/leitura/` |
