# Ango Virtual Store — MVP 0.1

Protótipo inicial de catálogo comunitário angolano (React + Vite + Supabase).

## Incluído
- Página inicial responsiva, pesquisa e filtros.
- Login e registo por email via Supabase Auth.
- Formulário para publicar nome, categoria, descrição, link, imagem e vídeo.
- Submissões ficam `pending`; o catálogo público lê apenas `approved`.
- SQL inicial com Row Level Security (RLS).
- Conteúdo demonstrativo aparece enquanto Supabase não está configurado.

## Executar
1. Instala Node.js LTS.
2. Extrai o ZIP e abre a pasta no terminal.
3. Executa `npm install` e `npm run dev`.
4. Copia `.env.example` para `.env` e configura as variáveis.

## Supabase já ligado
O MVP foi preparado para o projeto Supabase **Ango-digital store** (`dbzvvkjogsabhzxqwuck`). A tabela `public.projects`, as políticas RLS e as permissões base já foram aplicadas no projeto conectado. O `.env.example` contém a URL e a chave **publishable** pública desse projeto.

1. Copia `.env.example` para `.env` (ou `.env.local`).
2. No Supabase, abre Authentication > URL Configuration e adiciona o URL local `http://localhost:5173` e, depois de publicar, o endereço do site como Site URL e Redirect URL.
3. Em Authentication > Providers, confirma que Email está ativo.
4. Para moderar, no Table Editor > `projects`, revê a publicação e muda `status` de `pending` para `approved` ou `rejected`.

**Segurança:** a chave `sb_publishable_...` é destinada ao frontend e não é uma chave secreta. Nunca uses `service_role` ou uma secret key no navegador, no GitHub ou em variáveis `VITE_*`.

## Publicar em Cloudflare Pages
1. Envia o código para um repositório GitHub.
2. Cria projeto em https://pages.cloudflare.com e liga o repositório.
3. Build command: `npm run build`; output directory: `dist`.
4. Adiciona `VITE_SUPABASE_URL` e `VITE_SUPABASE_ANON_KEY` nas variáveis de build.
5. Usa o domínio gratuito `*.pages.dev` para testar.

## Segurança antes de abrir ao público
- Nunca colocar `service_role` key no navegador, GitHub ou variáveis `VITE_*`.
- A chave anon/publishable é pública por desenho; RLS é essencial.
- O SQL é base inicial, não auditoria de segurança. Rever policies e validar URLs.
- MVP não permite upload de APK/ZIP. Começa com links externos, imagem e vídeo.
- Antes de aceitar ficheiros: definir limites de tamanho/tipo, Storage policies, análise antimalware e moderação.
- Configurar CAPTCHA/rate limiting, política de privacidade e canal de denúncia antes de divulgar.
- Rever os limites gratuitos e termos comerciais dos fornecedores.

## Limitações
Não é ainda produto de produção nem app Android nativa. Não inclui painel de administração, comentários, likes, anúncios ou upload de ficheiros. Aprovação é manual no Supabase. Testar e auditar antes de anunciar como plataforma segura.
