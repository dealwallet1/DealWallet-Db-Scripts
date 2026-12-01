-- Task: rename the store "Victoria Secret" to "Victoria's Secret" (correct brand name).
-- Run after the duplicate "Victorias Secret" is deleted.

-- 1) CHECK (expect exactly 1 row)
SELECT id, name
FROM public.stores
WHERE name = 'Victoria Secret';

-- 2) RENAME the store (expect 1 row)
UPDATE public.stores
SET name = 'Victoria''s Secret'
WHERE name = 'Victoria Secret'
RETURNING id, name;

-- 3) Update the company name on its coupons so they match (optional but recommended)
UPDATE public.cue_coupons
SET company_name = 'Victoria''s Secret'
WHERE store_id = (SELECT id FROM public.stores WHERE name = 'Victoria''s Secret')
RETURNING id, company_name;