WITH category_mapping (store_name, category_id) AS (
    VALUES
        ('Bath and Body Works', '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::uuid), -- Beauty & Personal Care
        ('Coke2Home',           '2db53905-91c9-4247-be3e-afcc4aec6112'::uuid), -- Groceries & Daily Essentials
        ('Etchcraft',           'd29a775f-be9a-425b-8390-4e2777ed9093'::uuid), -- Jewellery & Watches
        ('Eureka Forbes',       '2afd57d6-c614-4482-b9f1-78bbba75d335'::uuid), -- Electronics & Technology
        ('Havells',             '2afd57d6-c614-4482-b9f1-78bbba75d335'::uuid), -- Electronics & Technology
        ('Homes and Villas',    '32d9b7ab-1330-497b-ab05-276b80e7fdfe'::uuid), -- Travel & Transportation
        ('Hong''s Kitchen',     'efe4f581-3b3b-4a38-8b30-a83621ef7492'::uuid), -- Food & Dining
        ('Kitchens of India',   '2db53905-91c9-4247-be3e-afcc4aec6112'::uuid), -- Groceries & Daily Essentials
        ('Livpure Smart',       '2afd57d6-c614-4482-b9f1-78bbba75d335'::uuid), -- Electronics & Technology
        ('Malaysia Airlines',   '32d9b7ab-1330-497b-ab05-276b80e7fdfe'::uuid), -- Travel & Transportation
        ('Marcopolohotels',     '32d9b7ab-1330-497b-ab05-276b80e7fdfe'::uuid), -- Travel & Transportation
        ('Orbitz',              '32d9b7ab-1330-497b-ab05-276b80e7fdfe'::uuid), -- Travel & Transportation
        ('Preethi',             '2afd57d6-c614-4482-b9f1-78bbba75d335'::uuid), -- Electronics & Technology
        ('Whirlpool',           '2afd57d6-c614-4482-b9f1-78bbba75d335'::uuid), -- Electronics & Technology
        ('HomeRun',             'a264cb33-226b-4495-8f78-d70a73c9f066'::uuid), -- Retail & Shopping
        ('Homedepot',           'a264cb33-226b-4495-8f78-d70a73c9f066'::uuid)  -- Retail & Shopping
)
UPDATE public.stores s
SET category_id = cm.category_id
FROM category_mapping cm
WHERE LOWER(TRIM(s.name)) = LOWER(TRIM(cm.store_name))
  AND s.category_id IS DISTINCT FROM cm.category_id
RETURNING s.id, s.name, s.category_id;
