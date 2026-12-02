-- Rückweg: stellt die am 24.11.2026 entfernten Speicher-Regeln exakt wieder her.
create policy "Allow anon delete buehnenanweisungen" on storage.objects for delete to anon
  using ((bucket_id = 'crm-app'::text) and ((storage.foldername(name))[1] = 'buehnenanweisungen'::text));
create policy "Allow anon select buehnenanweisungen" on storage.objects for select to anon
  using ((bucket_id = 'crm-app'::text) and ((storage.foldername(name))[1] = 'buehnenanweisungen'::text));
create policy "Allow anon update buehnenanweisungen" on storage.objects for update to anon
  using ((bucket_id = 'crm-app'::text) and ((storage.foldername(name))[1] = 'buehnenanweisungen'::text));
create policy "Allow anon upload buehnenanweisungen" on storage.objects for insert to anon
  with check ((bucket_id = 'crm-app'::text) and ((storage.foldername(name))[1] = 'buehnenanweisungen'::text));
create policy "Allow anon upload email attachments" on storage.objects for insert to public
  with check (bucket_id = 'email-attachments'::text);
create policy "Public read email attachments" on storage.objects for select to public
  using (bucket_id = 'email-attachments'::text);
