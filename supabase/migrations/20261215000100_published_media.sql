BEGIN;
INSERT INTO storage.buckets(id,name,public) VALUES ('studio-published','studio-published',true) ON CONFLICT(id) DO NOTHING;
DROP POLICY IF EXISTS "Admin published media" ON storage.objects;
CREATE POLICY "Admin published media" ON storage.objects FOR ALL TO authenticated USING (bucket_id='studio-published' AND public.is_studio_admin()) WITH CHECK (bucket_id='studio-published' AND public.is_studio_admin());
COMMIT;