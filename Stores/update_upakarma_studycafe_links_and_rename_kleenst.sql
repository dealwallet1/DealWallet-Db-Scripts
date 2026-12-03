--Update the links of Upakarma and Studycafe (expect 2 rows):

-- sql
WITH changes(store_name, url) AS (
    VALUES
        ('Upakarma',  'https://upakarma.com/'),
        ('Studycafe', 'https://studycafe.in/')
)
UPDATE public.stores s
SET store_link = c.url,
    website    = c.url,
    link       = c.url
FROM changes c
WHERE LOWER(TRIM(s.name)) = LOWER(TRIM(c.store_name))
RETURNING s.id, s.name, s.store_link, s.website, s.link;

-- Rename Kleenst to Kleenest. This query renames it only if no other store has the name "Kleenest" or "KleeNest":

-- sql
UPDATE public.stores s
SET name = 'Kleenest'
WHERE LOWER(TRIM(s.name)) = 'kleenst'
  AND NOT EXISTS (
        SELECT 1 FROM public.stores x
        WHERE LOWER(TRIM(x.name)) = 'kleenest' AND x.id <> s.id)
RETURNING s.id, s.name;