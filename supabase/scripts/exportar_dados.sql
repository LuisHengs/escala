-- Exportação dos dados do app (SOMENTE LEITURA: não altera nada).
-- Seguro para rodar no escala-prod.
--
-- COMO USAR: cole no SQL Editor, clique em Run e depois em "Download CSV"
-- (ou "Export", conforme o painel). O resultado tem UMA linha por tabela:
--   tabela | linhas | dados (JSON com todas as linhas da tabela)
-- Guarde o arquivo num lugar PRIVADO (tem nomes de pessoas e de
-- responsáveis): nunca no Git, nunca num grupo de WhatsApp.
--
-- Fora da exportação, de propósito: convites (só guardam o hash e vencem
-- em 7 dias) e as senhas/sessões (o Google cuida do login).

select 'perfis' as tabela, count(*) as linhas,
       coalesce(jsonb_agg(to_jsonb(p) || jsonb_build_object('email', u.email)
                          order by p.nome), '[]'::jsonb) as dados
from public.perfis p
left join auth.users u on u.id = p.id
union all
select 'dados_responsavel', count(*),
       coalesce(jsonb_agg(to_jsonb(t) order by t.perfil_id), '[]'::jsonb)
from public.dados_responsavel t
union all
select 'locais', count(*),
       coalesce(jsonb_agg(to_jsonb(t) order by t.nome), '[]'::jsonb)
from public.locais t
union all
select 'missas', count(*),
       coalesce(jsonb_agg(to_jsonb(t) order by t.inicio), '[]'::jsonb)
from public.missas t
union all
select 'escalacoes', count(*),
       coalesce(jsonb_agg(to_jsonb(t) order by t.id), '[]'::jsonb)
from public.escalacoes t
union all
select 'trocas', count(*),
       coalesce(jsonb_agg(to_jsonb(t) order by t.id), '[]'::jsonb)
from public.trocas t
union all
select 'exportado_em', 0, to_jsonb(now());
