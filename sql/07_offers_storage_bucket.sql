-- v2.14.0: באקט ציבורי לקבצי הצעות מחיר — הלקוח מקבל קישור ל-PDF בוואטסאפ
insert into storage.buckets (id, name, public)
values ('offers', 'offers', true)
on conflict (id) do nothing;

create policy "offers upload by staff" on storage.objects
for insert to authenticated
with check (bucket_id = 'offers');

create policy "offers update by staff" on storage.objects
for update to authenticated
using (bucket_id = 'offers')
with check (bucket_id = 'offers');
