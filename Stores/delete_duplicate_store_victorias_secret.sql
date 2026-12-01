-- Task: delete the duplicate store "Victorias Secret" (empty duplicate of "Victoria Secret").
-- Victoria Secret   : Fashion & Lifestyle, 56 deals, 8 coupons  (kept)
-- Victorias Secret  : Retail & Shopping,    0 deals,  0 coupons (deleted)

-- 1) CHECK (expect 2 rows)
SELECT s.id, s.name, pc.name AS category,
  (SELECT COUNT(*) FROM public.cue_coupons c WHERE c.store_id = s.id) AS coupons,
  (SELECT COUNT(*) FROM public.products p WHERE p.store_id = s.id)   AS products
FROM public.stores s
LEFT JOIN public.parent_categories pc ON pc.id = s.category_id
WHERE s.name IN ('Victoria Secret', 'Victorias Secret')
ORDER BY s.name;

-- 2) DELETE the duplicate "Victorias Secret" (expect 1 row; only if it has no coupons and no products)
DELETE FROM public.stores s
WHERE s.name = 'Victorias Secret'
  AND NOT EXISTS (SELECT 1 FROM public.cue_coupons c WHERE c.store_id = s.id)
  AND NOT EXISTS (SELECT 1 FROM public.products p WHERE p.store_id = s.id)
RETURNING s.id, s.name;