DELETE FROM public.stores
WHERE LOWER(TRIM(name)) = 'The Pink Foundry'
RETURNING id, name;