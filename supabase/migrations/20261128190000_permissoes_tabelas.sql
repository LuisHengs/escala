-- Migration 24: permissões das tabelas.
--
-- Projetos novos do Supabase NÃO dão permissão de tabela por padrão (o
-- escala-dev, mais antigo, dava). Sem o GRANT, o app falha com
-- "permission denied for table ..." mesmo com a RLS correta.
--
-- Regra: quem está logado só LÊ (a RLS decide quais linhas); toda escrita
-- passa pelas funções "security definer". anon (sem login) não toca em nada.

revoke all on public.locais, public.perfis, public.missas, public.escalacoes,
              public.trocas, public.dados_responsavel, public.convites
  from anon, authenticated;

grant select on public.locais, public.perfis, public.missas,
                public.escalacoes, public.trocas, public.dados_responsavel,
                public.convites
  to authenticated;

notify pgrst, 'reload schema';
