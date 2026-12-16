-- Roteiro aberto a todos (leitura). Editar continua exigindo a senha da equipe.
drop policy if exists "hinario todos leem" on public.hinario_docs;
create policy "hinario todos leem" on public.hinario_docs for select to anon, authenticated using (true);
