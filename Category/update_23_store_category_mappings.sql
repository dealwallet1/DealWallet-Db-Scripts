BEGIN;

WITH category_mapping (store_name, category_id) AS (
    VALUES
        ('BeatO',               '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::UUID), -- Health & Pharmacy
        ('CakeZone',            'efe4f581-3b3b-4a38-8b30-a83621ef7492'::UUID), -- Food & Dining
        ('Dominos',             'efe4f581-3b3b-4a38-8b30-a83621ef7492'::UUID), -- Food & Dining
        ('Drink Prime',         '2afd57d6-c614-4482-b9f1-78bbba75d335'::UUID), -- Electronics & Technology
        ('Kapiva',              '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::UUID), -- Health & Pharmacy
        ('Myfrido',             '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::UUID), -- Health & Pharmacy
        ('Neuherbs',            '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::UUID), -- Health & Pharmacy
        ('Nourish Mantra',      '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::UUID), -- Beauty & Personal Care
        ('Organic india',       '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::UUID), -- Health & Pharmacy
        ('Popeyes',             'efe4f581-3b3b-4a38-8b30-a83621ef7492'::UUID), -- Food & Dining
        ('Soulflower',          '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::UUID), -- Beauty & Personal Care
        ('Starbucks',           'efe4f581-3b3b-4a38-8b30-a83621ef7492'::UUID), -- Food & Dining
        ('Studycafe',           '763737ba-51cd-4c97-ac07-c2942e59b9f1'::UUID), -- Professional & Local Services
        ('The Good Bug',        '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::UUID), -- Health & Pharmacy
        ('TheManCompany',       '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::UUID), -- Beauty & Personal Care
        ('Traveloka',           '32d9b7ab-1330-497b-ab05-276b80e7fdfe'::UUID), -- Travel & Transportation
        ('Try Bloom',           '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::UUID), -- Health & Pharmacy
        ('Upakarma',            '5352c50c-a00f-4fa6-ad26-6ecec7e35d80'::UUID), -- Health & Pharmacy
        ('vyom india organics', '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::UUID), -- Beauty & Personal Care
        ('Wounderchef',         '0774861f-0937-41d6-bda4-e7d9718c14d2'::UUID), -- Furniture & Home Decor
        ('Yardley',             '96b5c3bb-c9e4-4d0f-aaa7-975e6b0b48f5'::UUID), -- Beauty & Personal Care
        ('Zomato',              'efe4f581-3b3b-4a38-8b30-a83621ef7492'::UUID), -- Food & Dining
        ('Gourmet Craft Foods', 'efe4f581-3b3b-4a38-8b30-a83621ef7492'::UUID)  -- Food & Dining
)
UPDATE public.stores AS s
SET category_id = cm.category_id
FROM category_mapping AS cm
WHERE LOWER(TRIM(s.name)) = LOWER(TRIM(cm.store_name))
  AND s.category_id IS DISTINCT FROM cm.category_id
RETURNING
    s.name AS store_name,
    s.category_id AS updated_category_id;

-- Verify the updated stores before committing.
SELECT
    s.name AS store_name,
    pc.name AS updated_category
FROM public.stores AS s
JOIN public.parent_categories AS pc
    ON pc.id = s.category_id
WHERE LOWER(TRIM(s.name)) IN (
    'beato', 'cakezone', 'dominos', 'drink prime', 'kapiva',
    'myfrido', 'neuherbs', 'nourish mantra', 'organic india',
    'popeyes', 'soulflower', 'starbucks', 'studycafe',
    'the good bug', 'themancompany', 'traveloka', 'try bloom',
    'upakarma', 'vyom india organics', 'wounderchef',
    'yardley', 'zomato', 'gourmet craft foods'
)
ORDER BY s.name;

-- Run COMMIT only after checking the results.
-- COMMIT;

-- If anything is incorrect:
-- ROLLBACK;