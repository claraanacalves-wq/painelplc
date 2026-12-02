# Painel do PLC

Painel interno do Pequena Londres Club: visão geral, eventos, financeiro, tarefas, parcerias, metas, documentos e diretrizes.

É uma página única (`index.html`), sem build.

## Onde os dados ficam

- **Aberto dentro do Claude** (artifact): os dados são compartilhados entre Ana Clara e Mayara.
- **Aberto fora do Claude** (GitHub Pages, Vercel ou arquivo local): roda em modo local, e os dados ficam salvos só no navegador de quem abriu.

Para ter os dados sincronizados fora do Claude, é preciso ligar um banco (Supabase ou Firebase) com login.

## Publicar

- **Vercel:** importe este repositório e faça o deploy, sem nenhuma configuração.
- **GitHub Pages:** Settings → Pages → Branch `main` / root.
