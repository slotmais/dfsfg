# 🎬 StreamLembrete

Sistema pessoal de gerenciamento de clientes de streaming com controle de pagamentos e envio de lembretes via WhatsApp.

## ✨ Funcionalidades

- 📊 **Dashboard** — estatísticas em tempo real, alertas de vencimento, faturamento mensal
- 👥 **Gestão de Clientes** — cadastrar, editar, excluir, buscar e filtrar
- 💰 **Pagamentos** — registrar pagamentos, atualizar vencimento automaticamente, histórico mensal
- 📲 **WhatsApp** — envio de lembretes e recibos via link `wa.me`
- 🔴🟡 **Alertas visuais** — destaque automático para clientes vencidos (vermelho) e próximos de vencer (amarelo)
- 🔐 **Autenticação** — login seguro via Supabase Auth

---

## 🚀 Setup rápido

### 1. Clonar e instalar

```bash
git clone <seu-repo>
cd streamlembrete
npm install
```

### 2. Configurar Supabase

1. Crie um projeto em [supabase.com](https://supabase.com)
2. Vá em **SQL Editor** e execute o conteúdo de `supabase-setup.sql`
3. Crie um usuário em **Authentication → Users → Add user**

### 3. Variáveis de ambiente

```bash
cp .env.example .env.local
```

Edite `.env.local`:

```env
NEXT_PUBLIC_SUPABASE_URL=https://seu-projeto.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=sua-anon-key
```

Encontre esses valores em **Settings → API** no Supabase.

### 4. Rodar localmente

```bash
npm run dev
```

Acesse `http://localhost:3000` e faça login com o usuário criado no Supabase.

---

## 🌐 Deploy na Vercel

1. Importe o repositório no [vercel.com](https://vercel.com)
2. Adicione as variáveis de ambiente:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
3. Clique em **Deploy** ✅

---

## 📁 Estrutura do projeto

```
streamlembrete/
├── app/
│   ├── layout.tsx          # Layout raiz
│   ├── page.tsx            # Redirect para /dashboard
│   ├── globals.css         # Design system global
│   ├── login/
│   │   └── page.tsx        # Página de login
│   ├── dashboard/
│   │   ├── layout.tsx      # Layout protegido
│   │   └── page.tsx        # Dashboard com stats
│   ├── clientes/
│   │   ├── layout.tsx
│   │   └── page.tsx        # Gestão de clientes
│   └── pagamentos/
│       ├── layout.tsx
│       └── page.tsx        # Histórico de pagamentos
├── components/
│   ├── Sidebar.tsx         # Navegação lateral
│   ├── ClienteForm.tsx     # Modal cadastro/edição
│   ├── PagamentoModal.tsx  # Modal de pagamento
│   └── Toast.tsx           # Notificações
├── lib/
│   └── supabase.ts         # Client + tipos
├── utils/
│   ├── dates.ts            # Funções de data
│   └── whatsapp.ts         # Links WhatsApp
├── supabase-setup.sql      # Script SQL completo
└── .env.example
```

---

## 📲 Integração WhatsApp

O sistema usa links `wa.me` para abrir conversas diretamente:

```
https://wa.me/{telefone}?text={mensagem_codificada}
```

**Lembrete de vencimento:**
> Olá João, sua assinatura de streaming vence dia 15/03/2026. Para evitar bloqueio, realize o pagamento de R$ 25,00. Obrigado! 🎬

**Recibo de pagamento:**
> Olá João, recebemos seu pagamento de R$ 25,00. ✅ Sua assinatura está ativa até 15/04/2026. Obrigado pela preferência! 🎬

---

## 🎨 Design

- **Tema:** Dark mode, estilo industrial/tech
- **Fontes:** Space Mono (display) + DM Sans (corpo)
- **Cores de status:** 🟢 Verde (ativo) · 🟡 Amarelo (vencendo) · 🔴 Vermelho (vencido)

---

## 🛠 Stack

- **Frontend:** Next.js 14 (App Router), React 18, TailwindCSS
- **Backend:** Supabase (PostgreSQL + Auth)
- **Deploy:** Vercel

---

## 📋 Notas

- O sistema é de **uso pessoal** (1 administrador)
- O RLS do Supabase garante que apenas usuários autenticados acessem os dados
- Telefones devem incluir o DDD. O sistema adiciona `55` (Brasil) automaticamente no link WhatsApp
