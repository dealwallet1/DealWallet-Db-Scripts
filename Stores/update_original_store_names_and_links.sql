WITH changes(old_name, new_name, url) AS (
    VALUES
        ('aqara-shop.co',      'Aqara',     'https://www.aqara.com/en/'),
        ('Myprotein Thailand', 'Myprotein', 'https://www.myprotein.co.in/'),
        ('Sylvi',              'Sylvi',     'https://sylvi.in/'),
        ('Pattern',            'Pattern',   'https://www.pattern.com/'),
        ('Eyejack',            'Eyejack',   'https://www.eyejack.in/')
)
UPDATE public.stores s
SET name       = c.new_name,
    store_link = c.url,
    website    = c.url,
    link       = c.url
FROM changes c
WHERE LOWER(TRIM(s.name)) = LOWER(TRIM(c.old_name))
  AND NOT EXISTS (   -- do not create a second store with the same name
        SELECT 1 FROM public.stores x
        WHERE LOWER(TRIM(x.name)) = LOWER(c.new_name) AND x.id <> s.id)
RETURNING s.id, s.name, s.store_link, s.website, s.link;
