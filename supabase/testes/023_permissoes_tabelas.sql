-- Teste PT1 a PT3: permissões das TABELAS (o "portão" antes da RLS).
--   [PT1] logado (authenticated) consegue LER toda tabela que tem política
--         de leitura (sem isso o app dá "permission denied", como no prod)
--   [PT2] logado NÃO tem insert/update/delete/truncate em nenhuma tabela
--         (toda escrita passa pelas funções)
--   [PT3] anon (sem login) não tem permissão nenhuma em nenhuma tabela
--
-- Motivo: projetos novos do Supabase não dão permissão de tabela por padrão;
-- o escala-dev antigo dava, e escondeu a falta (o escala-prod quebrou).
--
-- COMO RODAR: cole TUDO no SQL Editor e clique em Run.
--   Sucesso -> "Success. No rows returned"
--   Falha   -> erro vermelho começando com "FALHOU [..]: ..."

do $$
declare
  r record;
begin
  -- [PT1]
  for r in
    select distinct p.tablename
    from pg_policies p
    where p.schemaname = 'public'
      and p.cmd = 'SELECT'
      and 'authenticated' = any (p.roles)
  loop
    if not has_table_privilege('authenticated',
         format('public.%I', r.tablename), 'select') then
      raise exception 'FALHOU [PT1]: authenticated sem SELECT em public.%',
        r.tablename;
    end if;
  end loop;

  -- [PT2] e [PT3]
  for r in
    select c.relname
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'public' and c.relkind in ('r', 'p')
  loop
    if has_table_privilege('authenticated', format('public.%I', r.relname),
         'insert, update, delete, truncate') then
      raise exception 'FALHOU [PT2]: authenticated com escrita direta em public.%',
        r.relname;
    end if;
    if has_any_column_privilege('anon', format('public.%I', r.relname),
         'select, insert, update, references')
       or has_table_privilege('anon', format('public.%I', r.relname),
         'delete, truncate, trigger') then
      raise exception 'FALHOU [PT3]: anon com permissão em public.%', r.relname;
    end if;
  end loop;
end $$;
