-- À exécuter une seule fois dans Supabase > SQL Editor.
-- Crée un espace de stockage privé pour chaque utilisateur.
insert into storage.buckets (id, name, public, file_size_limit)
values ('student-documents', 'student-documents', false, 26214400)
on conflict (id) do update set public = false, file_size_limit = 26214400;

drop policy if exists "Users can read their own student documents" on storage.objects;
create policy "Users can read their own student documents"
on storage.objects for select to authenticated
using (bucket_id = 'student-documents' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users can upload their own student documents" on storage.objects;
create policy "Users can upload their own student documents"
on storage.objects for insert to authenticated
with check (bucket_id = 'student-documents' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users can update their own student documents" on storage.objects;
create policy "Users can update their own student documents"
on storage.objects for update to authenticated
using (bucket_id = 'student-documents' and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'student-documents' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users can delete their own student documents" on storage.objects;
create policy "Users can delete their own student documents"
on storage.objects for delete to authenticated
using (bucket_id = 'student-documents' and (storage.foldername(name))[1] = auth.uid()::text);
