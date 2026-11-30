SELECT id, name, store_link, website, link
FROM public.stores
WHERE name ILIKE 'Verthpc';

UPDATE public.stores
SET store_link = 'https://verthpc.wordpress.com/',
    website    = 'https://verthpc.wordpress.com/',
    link       = 'https://verthpc.wordpress.com/'
WHERE name ILIKE 'Verthpc'
RETURNING id, name, store_link, website, link;