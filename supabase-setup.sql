-- StreamLembrete - Supabase SQL Setup
-- Execute este script no SQL Editor do Supabase

-- =============================================
-- Tabela: clientes
-- =============================================
CREATE TABLE IF NOT EXISTS public.clientes (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  nome TEXT NOT NULL,
  telefone TEXT NOT NULL,
  endereco TEXT NOT NULL DEFAULT '',
  valor_mensal NUMERIC(10, 2) NOT NULL,
  data_vencimento DATE NOT NULL,
  status TEXT NOT NULL DEFAULT 'Ativo' CHECK (status IN ('Ativo', 'Vencido')),
  observacoes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =============================================
-- Tabela: pagamentos
-- =============================================
CREATE TABLE IF NOT EXISTS public.pagamentos (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  cliente_id UUID NOT NULL REFERENCES public.clientes(id) ON DELETE CASCADE,
  valor NUMERIC(10, 2) NOT NULL,
  data_pagamento DATE NOT NULL,
  metodo_pagamento TEXT NOT NULL CHECK (metodo_pagamento IN ('Pix', 'Dinheiro', 'Cartão')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =============================================
-- Índices
-- =============================================
CREATE INDEX IF NOT EXISTS idx_clientes_status ON public.clientes(status);
CREATE INDEX IF NOT EXISTS idx_clientes_data_vencimento ON public.clientes(data_vencimento);
CREATE INDEX IF NOT EXISTS idx_pagamentos_cliente_id ON public.pagamentos(cliente_id);
CREATE INDEX IF NOT EXISTS idx_pagamentos_data ON public.pagamentos(data_pagamento);

-- =============================================
-- Row Level Security (RLS)
-- =============================================
ALTER TABLE public.clientes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pagamentos ENABLE ROW LEVEL SECURITY;

-- Política: apenas usuário autenticado pode acessar
CREATE POLICY "Authenticated users can manage clientes"
  ON public.clientes
  FOR ALL
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Authenticated users can manage pagamentos"
  ON public.pagamentos
  FOR ALL
  TO authenticated
  USING (true)
  WITH CHECK (true);

-- =============================================
-- Dados de exemplo (opcional - remova se não quiser)
-- =============================================
-- INSERT INTO public.clientes (nome, telefone, endereco, valor_mensal, data_vencimento, status, observacoes)
-- VALUES
--   ('João Silva', '5511999990001', 'Rua das Flores, 123', 25.00, CURRENT_DATE + 2, 'Ativo', 'Netflix + Prime'),
--   ('Maria Santos', '5511999990002', 'Av. Brasil, 456', 30.00, CURRENT_DATE - 1, 'Vencido', 'Disney+'),
--   ('Pedro Costa', '5511999990003', 'Rua Central, 789', 20.00, CURRENT_DATE + 10, 'Ativo', 'Streaming básico'),
--   ('Ana Oliveira', '5511999990004', 'Rua Nova, 321', 35.00, CURRENT_DATE + 1, 'Ativo', 'Plano família');
