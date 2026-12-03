-- Update category mappings for 4 stores
-- Current Category: Finance & Insurance

WITH category_mapping (store_name, category_id) AS (
    VALUES
        ('Matrix',     '464184d0-fec2-4a38-abb8-04f70e6e8be8'::uuid), -- Telecom & Recharge
        ('Paytm Mall', '87139e38-6efa-4363-8c51-f4059d23cac3'::uuid), -- E-commerce Marketplace
        ('Stylewe',    'adc60933-703a-4ba1-838f-dcf70e7b7cae'::uuid), -- Fashion & Lifestyle
        ('Tata Neu',   '87139e38-6efa-4363-8c51-f4059d23cac3'::uuid)  -- E-commerce Marketplace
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