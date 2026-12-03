-- Update store links, categories, and logo for Flash App and Granola

WITH store_updates (
    store_name,
    store_url,
    category_id,
    image_url
) AS (
    VALUES
        (
            'Flash App',
            'https://flash.tech/',
            'a264cb33-226b-4495-8f78-d70a73c9f066'::uuid, -- Retail & Shopping
            NULL::text
        ),
        (
            'Granola',
            'https://www.granola.ai/',
            '763737ba-51cd-4c97-ac07-c2942e59b9f1'::uuid, -- Professional & Local Services
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLnjHlCct7NjeGueQf_LAk5-PffCXTYK-Midk8zzkbhw&s=10'
        )
)
UPDATE public.stores AS s
SET
    store_link = u.store_url,
    website = u.store_url,
    link = u.store_url,
    category_id = u.category_id,
    image_link = COALESCE(u.image_url, s.image_link)
FROM store_updates AS u
WHERE LOWER(TRIM(s.name)) = LOWER(TRIM(u.store_name))
  AND (
      s.store_link IS DISTINCT FROM u.store_url
      OR s.website IS DISTINCT FROM u.store_url
      OR s.link IS DISTINCT FROM u.store_url
      OR s.category_id IS DISTINCT FROM u.category_id
      OR (
          u.image_url IS NOT NULL
          AND s.image_link IS DISTINCT FROM u.image_url
      )
  )
RETURNING
    s.id,
    s.name,
    s.store_link,
    s.website,
    s.link,
    s.category_id,
    s.image_link;