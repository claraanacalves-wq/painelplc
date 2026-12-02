# Painel do PLC

Painel interno do Pequena Londres Club: visão geral, eventos, financeiro, tarefas, parcerias, metas, documentos e diretrizes.

É uma página única (`index.html`), sem build.

## Onde os dados ficam

Os dados ficam no Supabase (projeto `painelplc`), na tabela `items`. Só entra quem recebe um link de acesso por e-mail e está na tabela `allowed_emails`.

- O esquema e os dados iniciais estão em `supabase/schema.sql`.
- Para liberar alguém: em Authentication → Users, use "Invite user" e, no SQL Editor, rode `insert into allowed_emails values ('email@exemplo.com');`.
- A chave `sb_publishable_...` no `index.html` é pública por design; a proteção vem das regras (RLS) do banco.
- Aberto dentro do Claude (artifact), o painel usa o banco do próprio Claude.

## Publicar

- **Vercel:** cada push na `main` publica sozinho.
