DROP POLICY IF EXISTS portraits_select_pack_covers ON storage.objects;
CREATE POLICY portraits_select_pack_covers ON storage.objects FOR SELECT TO authenticated
USING (
  bucket_id = 'portraits'
  AND (storage.foldername(name))[2] = 'pack-cover'
  AND EXISTS (
    SELECT 1 FROM public.content_packs p
    WHERE p.cover_path = objects.name
      AND (storage.foldername(objects.name))[1] = p.owner_id::text
      AND (p.owner_id = (select auth.uid())
           OR p.visibility = 'public'
           OR private.pack_shared_with(p.name, p.owner_id, (select auth.uid())))
  )
);