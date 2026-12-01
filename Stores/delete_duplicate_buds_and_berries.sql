DELETE FROM public.stores
WHERE LOWER(TRIM(name)) = 'buds and berries'
RETURNING id, name;