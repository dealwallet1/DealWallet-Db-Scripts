-- Update category mappings for 5 stores
-- Current Category: Jewellery & Watches

WITH category_mapping (store_name, category_id) AS (
    VALUES
        ('Budget Family Breaks', '32d9b7ab-1330-497b-ab05-276b80e7fdfe'::uuid), -- Travel & Transportation
        ('Pacco Italiano',       '2db53905-91c9-4247-be3e-afcc4aec6112'::uuid), -- Groceries & Daily Essentials
        ('Wahl',                 '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::uuid), -- Beauty & Personal Care
        ('Whsmith - UK',         'a264cb33-226b-4495-8f78-d70a73c9f066'::uuid), -- Retail & Shopping
        ('CoinBazaar',           'a264cb33-226b-4495-8f78-d70a73c9f066'::uuid)  -- Retail & Shopping
)
UPDATE public.stores AS s
SET category_id = cm.category_id
FROM category_mapping AS cm
WHERE LOWER(TRIM(s.name)) = LOWER(TRIM(cm.store_name))
  AND s.category_id IS DISTINCT FROM cm.category_id
RETURNING
    s.id,
    s.name AS store_name,
    s.category_id AS updated_category_id;