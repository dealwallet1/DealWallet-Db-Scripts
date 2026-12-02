WITH category_mapping (store_name, category_id) AS (
    VALUES
        ('Black Carrot',       '0774861f-0937-41d6-bda4-e7d9718c14d2'::uuid), -- Furniture & Home Decor
        ('Byrokko World',      '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::uuid), -- Beauty & Personal Care
        ('Lazada',             '87139e38-6efa-4363-8c51-f4059d23cac3'::uuid), -- E-commerce Marketplace
        ('Medikabazaar',       '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::uuid), -- Health & Pharmacy
        ('Olivieri 1882',      'efe4f581-3b3b-4a38-8b30-a83621ef7492'::uuid), -- Food & Dining
        ('Policybazaar',       '2cedbfa8-77bb-49c8-9d13-0dff8dc30166'::uuid), -- Finance & Insurance
        ('Techjockey',         '79f2782c-1b6d-40a0-a812-af097ef61a0e'::uuid), -- Software & Digital Services
        ('Travis Perkins UK',  'a264cb33-226b-4495-8f78-d70a73c9f066'::uuid), -- Retail & Shopping
        ('aqara-shop.co',      '2afd57d6-c614-4482-b9f1-78bbba75d335'::uuid), -- Electronics & Technology
        ('Myprotein Thailand', '51561884-f71d-4fb4-9c29-6aba2cf5406c'::uuid), -- Sports & Fitness
        ('Candere',            'd29a775f-be9a-425b-8390-4e2777ed9093'::uuid), -- Jewellery & Watches
        ('Giva',               'd29a775f-be9a-425b-8390-4e2777ed9093'::uuid), -- Jewellery & Watches
        ('Inaya Accessories',  'd29a775f-be9a-425b-8390-4e2777ed9093'::uuid), -- Jewellery & Watches
        ('Palmonas',           'd29a775f-be9a-425b-8390-4e2777ed9093'::uuid), -- Jewellery & Watches
        ('Sylvi',              'd29a775f-be9a-425b-8390-4e2777ed9093'::uuid), -- Jewellery & Watches
        ('chumbak',            '0774861f-0937-41d6-bda4-e7d9718c14d2'::uuid), -- Furniture & Home Decor
        ('Plush For Her',      '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::uuid), -- Beauty & Personal Care
        ('Pilolo',             'c741e857-9fc5-4f6f-a66c-2cfa9eed610e'::uuid), -- Baby & Kids
        ('My Eloura',          '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::uuid), -- Health & Pharmacy
        ('Fynd',               '79f2782c-1b6d-40a0-a812-af097ef61a0e'::uuid)  -- Software & Digital Services
)
UPDATE public.stores s
SET category_id = cm.category_id
FROM category_mapping cm
WHERE LOWER(TRIM(s.name)) = LOWER(TRIM(cm.store_name))
  AND s.category_id IS DISTINCT FROM cm.category_id
RETURNING s.id, s.name, s.category_id;