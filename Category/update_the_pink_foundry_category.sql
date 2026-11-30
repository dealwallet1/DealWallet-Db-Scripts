-- 1. Check the store
SELECT id, name, category_id
FROM public.stores
WHERE name ILIKE 'The Pink Foundry';

-- 2. Update category to Beauty & Personal Care
UPDATE public.stores
SET category_id = '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::UUID
WHERE name ILIKE 'The Pink Foundry'
RETURNING id, name, category_id;
