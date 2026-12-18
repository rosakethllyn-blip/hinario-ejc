-- Marcações do roteiro ("já passou"): qualquer pessoa pode marcar e desmarcar, sem senha.
-- Vale só para col = 'rotfeito'; músicas e roteiro continuam exigindo a senha da equipe.
drop policy if exists "rotfeito todos marcam" on public.hinario_docs;
drop policy if exists "rotfeito todos atualizam" on public.hinario_docs;
drop policy if exists "rotfeito todos desmarcam" on public.hinario_docs;
create policy "rotfeito todos marcam" on public.hinario_docs for insert to anon, authenticated
  with check (col = 'rotfeito' and length(id) <= 100 and length(data::text) <= 300);
create policy "rotfeito todos atualizam" on public.hinario_docs for update to anon, authenticated
  using (col = 'rotfeito') with check (col = 'rotfeito' and length(id) <= 100 and length(data::text) <= 300);
create policy "rotfeito todos desmarcam" on public.hinario_docs for delete to anon, authenticated
  using (col = 'rotfeito');
select policyname, cmd from pg_policies where tablename = 'hinario_docs' order by policyname;
