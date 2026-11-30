SELECT id, name, category_id
FROM public.stores
WHERE name ILIKE 'Bcengi';

UPDATE public.stores
SET category_id = '464184d0-fec2-4a38-abb8-04f70e6e8be8'
WHERE name ILIKE 'Bcengi'
RETURNING id, name, category_id;