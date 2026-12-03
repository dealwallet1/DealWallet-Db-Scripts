-- =====================================================
-- Create Travel Accessories Subcategory and 24 Child Categories
-- Existing Parent Category ID:
-- c054b069-afe6-4c86-b46c-1d4c0f1adc86
-- =====================================================

BEGIN;

-- Step 1: Insert or reuse the Travel Accessories subcategory

INSERT INTO public.sssubcategories (
    name,
    parent_category_id
)
SELECT
    'Travel Accessories',
    'c054b069-afe6-4c86-b46c-1d4c0f1adc86'::UUID
WHERE EXISTS (
    SELECT 1
    FROM public.ppparent_categories
    WHERE id = 'c054b069-afe6-4c86-b46c-1d4c0f1adc86'::UUID
)
AND NOT EXISTS (
    SELECT 1
    FROM public.sssubcategories
    WHERE LOWER(TRIM(name)) = LOWER('Travel Accessories')
      AND parent_category_id =
          'c054b069-afe6-4c86-b46c-1d4c0f1adc86'::UUID
);

-- Step 2: Insert missing child categories

WITH subcategory AS (
    SELECT id
    FROM public.sssubcategories
    WHERE LOWER(TRIM(name)) = LOWER('Travel Accessories')
      AND parent_category_id =
          'c054b069-afe6-4c86-b46c-1d4c0f1adc86'::UUID
),
child_list (name) AS (
    VALUES
        ('Accessories Combo'),
        ('Backpacks & Duffel Bags'),
        ('Bag Charms'),
        ('Bags, Belts & Wallets Combo'),
        ('Batuas & Potlis'),
        ('Brooches'),
        ('Bucket Bags'),
        ('Carabiners'),
        ('Cardholders'),
        ('Clutches'),
        ('Garment Covers'),
        ('Handbags'),
        ('Handbags Accessories'),
        ('Key Chains'),
        ('Laptop Bags'),
        ('Luggage and Travel Bag'),
        ('Mini Bags'),
        ('Passport Holder'),
        ('Satchels'),
        ('Sling Bags'),
        ('Tie Pins'),
        ('Tote Bags'),
        ('Vanity Bags and Pouches'),
        ('Wallets and Card Cases')
)
INSERT INTO public.ccchild_categories (
    name,
    subcategory_id,
    source_path
)
SELECT
    cl.name,
    sc.id,
    'Travel Accessories/' || cl.name
FROM child_list cl
CROSS JOIN subcategory sc
WHERE NOT EXISTS (
    SELECT 1
    FROM public.ccchild_categories existing
    WHERE LOWER(TRIM(existing.name)) = LOWER(TRIM(cl.name))
      AND existing.subcategory_id = sc.id
);

-- Step 3: Verify the created hierarchy

SELECT
    pp.name AS parent_category,
    ss.name AS subcategory,
    cc.id AS child_category_id,
    cc.name AS child_category
FROM public.ppparent_categories pp
JOIN public.sssubcategories ss
    ON ss.parent_category_id = pp.id
JOIN public.ccchild_categories cc
    ON cc.subcategory_id = ss.id
WHERE pp.id = 'c054b069-afe6-4c86-b46c-1d4c0f1adc86'::UUID
  AND ss.name = 'Travel Accessories'
ORDER BY cc.name;

-- Expected child category count: 24

COMMIT;