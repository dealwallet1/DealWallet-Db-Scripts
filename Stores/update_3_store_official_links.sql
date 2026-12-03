-- Update official store links for 3 stores

WITH changes(store_name, url) AS (
    VALUES
        ('Budget Family Breaks', 'https://www.budgetfamilybreaks.co.uk/'),
        ('Pacco Italiano',       'https://www.paccoitaliano.co.uk/'),
        ('Whsmith - UK',         'https://www.whsmithplc.co.uk/')
)
UPDATE public.stores AS s
SET
    store_link = c.url,
    website    = c.url,
    link       = c.url
FROM changes AS c
WHERE LOWER(TRIM(s.name)) = LOWER(TRIM(c.store_name))
  AND (
      s.store_link IS DISTINCT FROM c.url
      OR s.website IS DISTINCT FROM c.url
      OR s.link IS DISTINCT FROM c.url
  )
RETURNING
    s.id,
    s.name,
    s.store_link,
    s.website,
    s.link;