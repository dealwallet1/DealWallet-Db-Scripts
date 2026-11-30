DELETE FROM public.stores
WHERE LOWER(TRIM(name)) = 'cosmic byte'
RETURNING id, name;