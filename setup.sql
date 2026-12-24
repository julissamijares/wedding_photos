insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('wedding', 'wedding', true, 5242880, array['image/jpeg']);

create policy "guests add photos" on storage.objects
  for insert to anon with check (bucket_id = 'wedding');

create policy "guests see photos" on storage.objects
  for select to anon using (bucket_id = 'wedding');
