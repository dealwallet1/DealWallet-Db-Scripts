SELECT
    id,
    name,
    parent_category_id
FROM public.sssubcategories
WHERE LOWER(TRIM(name)) IN (
    LOWER('Accessories Combo'),
    LOWER('Backpacks & Duffel Bags'),
    LOWER('Bag Charms'),
    LOWER('Bags, Belts & Wallets Combo'),
    LOWER('Batuas & Potlis'),
    LOWER('Brooches'),
    LOWER('Bucket Bags'),
    LOWER('Carabiners'),
    LOWER('Cardholders'),
    LOWER('Clutches'),
    LOWER('Garment Covers'),
    LOWER('Handbags'),
    LOWER('Handbags Accessories'),
    LOWER('Key Chains'),
    LOWER('Laptop Bags'),
    LOWER('Luggage and Travel Bag'),
    LOWER('Mini Bags'),
    LOWER('Passport Holder'),
    LOWER('Satchels'),
    LOWER('Sling Bags'),
    LOWER('Tie Pins'),
    LOWER('Tote Bags'),
    LOWER('Vanity Bags and Pouches'),
    LOWER('Wallets and Card Cases')
)
ORDER BY name;


BEGIN;

DELETE FROM public.sssubcategories
WHERE LOWER(TRIM(name)) IN (
    LOWER('Accessories Combo'),
    LOWER('Backpacks & Duffel Bags'),
    LOWER('Bag Charms'),
    LOWER('Bags, Belts & Wallets Combo'),
    LOWER('Batuas & Potlis'),
    LOWER('Brooches'),
    LOWER('Bucket Bags'),
    LOWER('Carabiners'),
    LOWER('Cardholders'),
    LOWER('Clutches'),
    LOWER('Garment Covers'),
    LOWER('Handbags'),
    LOWER('Handbags Accessories'),
    LOWER('Key Chains'),
    LOWER('Laptop Bags'),
    LOWER('Luggage and Travel Bag'),
    LOWER('Mini Bags'),
    LOWER('Passport Holder'),
    LOWER('Satchels'),
    LOWER('Sling Bags'),
    LOWER('Tie Pins'),
    LOWER('Tote Bags'),
    LOWER('Vanity Bags and Pouches'),
    LOWER('Wallets and Card Cases')
)
RETURNING id, name;

-- Verify before committing.
-- COMMIT;

-- If anything is incorrect:
-- ROLLBACK;

