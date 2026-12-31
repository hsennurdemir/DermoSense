-- 3 REAL ürün, 2026-12-06 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: combination_moisturizers_2026-12-06.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('GLYCERIN', 'REAL'),
('LAUROYL LYSINE', 'REAL'),
('NIACINAMIDE', 'REAL'),
('PENTYLENE GLYCOL', 'REAL'),
('SQUALANE', 'REAL'),
('DICAPRYLYL CARBONATE', 'REAL'),
('GLYCERYL CAPRYLATE/CAPRATE', 'REAL'),
('POLYGLYCERYL-3 METHYLGLUCOSE DISTEARATE', 'REAL'),
('PROPYLENE GLYCOL', 'REAL'),
('ARACHIDYL ALCOHOL', 'REAL'),
('CARBOMER', 'REAL'),
('BEHENYL ALCOHOL', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL'),
('Parfum', 'REAL'),
('FRUCTOOLIGOSACCHARIDES', 'REAL'),
('SODIUM CITRATE', 'REAL'),
('ARACHIDYL GLUCOSIDE', 'REAL'),
('XANTHAN GUM', 'REAL'),
('MANNITOL', 'REAL'),
('XYLITOL', 'REAL'),
('HEXYLDECANOL', 'REAL'),
('RHAMNOSE', 'REAL'),
('SODIUM PCA', 'REAL'),
('CITRIC ACID', 'REAL'),
('SODIUM HYALURONATE', 'REAL'),
('SACCHARIDE ISOMERATE', 'REAL'),
('PYRUS MALUS (APPLE) SEED EXTRACT', 'REAL'),
('BRASSICA CAMPESTRIS (RAPESEED) STEROLS', 'REAL'),
('TOCOPHEROL', 'REAL'),
('AVENE THERMAL SPRING WATER (AVENE AQUA)', 'REAL'),
('PROPYLENE GLYCOL DICAPRYLATE/DICAPRATE', 'REAL'),
('C14-22 ALCOHOLS', 'REAL'),
('DIMETHICONE', 'REAL'),
('ISOCETYL STEAROYL STEARATE', 'REAL'),
('TRIETHYLHEXANOIN', 'REAL'),
('1,2-HEXANEDIOL', 'REAL'),
('POLYMETHYL METHACRYLATE', 'REAL'),
('POTASSIUM CETYL PHOSPHATE', 'REAL'),
('ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 'REAL'),
('BENZOIC ACID', 'REAL'),
('C12-20 ALKYL GLUCOSIDE', 'REAL'),
('HYDROXYETHYL ACRYLATE/SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER', 'REAL'),
('PHYTOSTEROLS', 'REAL'),
('POLYSORBATE 60', 'REAL'),
('SCLEROTIUM GUM', 'REAL'),
('SODIUM HYDROXIDE', 'REAL'),
('SORBITAN ISOSTEARATE', 'REAL'),
('BUTYLENE GLYCOL', 'REAL'),
('COCO-CAPRYLATE/CAPRATE', 'REAL'),
('VITIS VINIFERA (GRAPE) FRUIT WATER', 'REAL'),
('SILICA', 'REAL'),
('TAPIOCA STARCH', 'REAL'),
('GLYCERYL STEARATE', 'REAL'),
('ISOSTEARYL ISOSTEARATE', 'REAL'),
('PALMITOYL GRAPE SEED EXTRACT', 'REAL'),
('ALCOHOL DENAT.', 'REAL'),
('ENANTIA CHLORANTHA BARK EXTRACT', 'REAL'),
('VITIS VINIFERA (GRAPE) JUICE', 'REAL'),
('HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 'REAL'),
('SODIUM PHYTATE', 'REAL'),
('PELARGONIUM GRAVEOLENS FLOWER OIL', 'REAL'),
('SODIUM CARBOXYMETHYL BETA-GLUCAN', 'REAL'),
('MENTHA PIPERITA (PEPPERMINT) OIL', 'REAL'),
('CITRAL', 'REAL'),
('CYMBOPOGON CITRATUS LEAF OIL', 'REAL'),
('SODIUM BENZOATE', 'REAL'),
('ROSMARINUS OFFICINALIS (ROSEMARY) LEAF OIL', 'REAL'),
('CITRONELLOL', 'REAL'),
('MALTODEXTRIN', 'REAL'),
('ORTHOSIPHON STAMINEUS EXTRACT', 'REAL'),
('POTASSIUM SORBATE', 'REAL'),
('LAVANDULA HYBRIDA OIL', 'REAL'),
('MELISSA OFFICINALIS LEAF OIL', 'REAL'),
('OLEANOLIC ACID', 'REAL'),
('GERANIOL', 'REAL'),
('LINALOOL', 'REAL'),
('LIMONENE', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-bioderma-hydrabio-light-20261206', 'Hydrabio Light Cream', 'Bioderma', 'moisturizer', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/hydrabio/light-cream', '2026-12-06', 'AQUA/WATER/EAU, GLYCERIN, LAUROYL LYSINE, NIACINAMIDE, PENTYLENE GLYCOL, SQUALANE, DICAPRYLYL CARBONATE, GLYCERYL CAPRYLATE/CAPRATE, POLYGLYCERYL-3 METHYLGLUCOSE DISTEARATE, PROPYLENE GLYCOL, ARACHIDYL ALCOHOL, CARBOMER, BEHENYL ALCOHOL, CAPRYLYL GLYCOL, FRAGRANCE (PARFUM), FRUCTOOLIGOSACCHARIDES, SODIUM CITRATE, ARACHIDYL GLUCOSIDE, XANTHAN GUM, MANNITOL, XYLITOL, HEXYLDECANOL, RHAMNOSE, SODIUM PCA, CITRIC ACID, SODIUM HYALURONATE, SACCHARIDE ISOMERATE, PYRUS MALUS (APPLE) SEED EXTRACT, BRASSICA CAMPESTRIS (RAPESEED) STEROLS, TOCOPHEROL.
Formula code: BI2092', 'REAL'),
('real-avene-hydrance-light-40ml-20261206', 'Hydrance Light Nemlendirici Krem 40 mL', 'Avène', 'moisturizer', 'complete', 'https://www.eau-thermale-avene.com.tr/p/hydrance-light-nemlendirici-emuelsiyon-3282770208962-89ed5d25', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA). GLYCERIN. PROPYLENE GLYCOL DICAPRYLATE/DICAPRATE. C14-22 ALCOHOLS. DIMETHICONE. ISOCETYL STEAROYL STEARATE. TRIETHYLHEXANOIN. 1,2-HEXANEDIOL. POLYMETHYL METHACRYLATE. POTASSIUM CETYL PHOSPHATE. ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER. BENZOIC ACID. C12-20 ALKYL GLUCOSIDE. FRAGRANCE (PARFUM). HYDROXYETHYL ACRYLATE/SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER. PHYTOSTEROLS. POLYSORBATE 60. SCLEROTIUM GUM. SODIUM HYDROXIDE. SORBITAN ISOSTEARATE. SQUALANE. WATER (AQUA)', 'REAL'),
('real-caudalie-vinopure-fluid-60ml-20261206', 'Vinopure Matlaştırıcı Fluid Krem 60 mL', 'Caudalie', 'moisturizer', 'complete', 'https://tr.caudalie.com/p/501R1/vinopure-akne-karsiti-matlastirici-fluid-krem-501r1.html', '2026-12-06', 'AQUA/WATER/EAU, BUTYLENE GLYCOL, COCO-CAPRYLATE/CAPRATE, VITIS VINIFERA (GRAPE) FRUIT WATER, SILICA, SQUALANE, GLYCERIN, TAPIOCA STARCH, GLYCERYL STEARATE, ISOSTEARYL ISOSTEARATE, PALMITOYL GRAPE SEED EXTRACT, ALCOHOL DENAT., ACRYLATES/ C10-30 ALKYL ACRYLATE CROSSPOLYMER, CAPRYLYL GLYCOL, XANTHAN GUM, ENANTIA CHLORANTHA BARK EXTRACT, PENTYLENE GLYCOL, POTASSIUM CETYL PHOSPHATE, VITIS VINIFERA (GRAPE) JUICE, TOCOPHEROL, HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL, SODIUM PHYTATE, CITRIC ACID, PELARGONIUM GRAVEOLENS FLOWER OIL, SODIUM HYDROXIDE, SODIUM CARBOXYMETHYL BETA-GLUCAN, MENTHA PIPERITA (PEPPERMINT) OIL, CITRAL, CYMBOPOGON CITRATUS LEAF OIL, SODIUM BENZOATE, ROSMARINUS OFFICINALIS (ROSEMARY) LEAF OIL, CITRONELLOL, MALTODEXTRIN, ORTHOSIPHON STAMINEUS EXTRACT, POTASSIUM SORBATE, LAVANDULA HYBRIDA OIL, MELISSA OFFICINALIS LEAF OIL, OLEANOLIC ACID, GERANIOL, LINALOOL, LIMONENE.
Formula code: 314/002
Source note: Kaynakta ACRYLATES/ C10-30 adında bulunan bölücü boşluk, eşleştirme kaydında kaldırıldı; ham metin korundu.', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-bioderma-hydrabio-light-20261206' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'LAUROYL LYSINE', 3
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'NIACINAMIDE', 4
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'PENTYLENE GLYCOL', 5
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'SQUALANE', 6
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'DICAPRYLYL CARBONATE', 7
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'GLYCERYL CAPRYLATE/CAPRATE', 8
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'POLYGLYCERYL-3 METHYLGLUCOSE DISTEARATE', 9
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'PROPYLENE GLYCOL', 10
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'ARACHIDYL ALCOHOL', 11
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'CARBOMER', 12
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'BEHENYL ALCOHOL', 13
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'CAPRYLYL GLYCOL', 14
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'Parfum', 15
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'FRUCTOOLIGOSACCHARIDES', 16
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'SODIUM CITRATE', 17
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'ARACHIDYL GLUCOSIDE', 18
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'XANTHAN GUM', 19
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'MANNITOL', 20
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'XYLITOL', 21
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'HEXYLDECANOL', 22
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'RHAMNOSE', 23
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'SODIUM PCA', 24
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'CITRIC ACID', 25
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'SODIUM HYALURONATE', 26
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'SACCHARIDE ISOMERATE', 27
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'PYRUS MALUS (APPLE) SEED EXTRACT', 28
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'BRASSICA CAMPESTRIS (RAPESEED) STEROLS', 29
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'TOCOPHEROL', 30
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'PROPYLENE GLYCOL DICAPRYLATE/DICAPRATE', 3
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'C14-22 ALCOHOLS', 4
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'DIMETHICONE', 5
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'ISOCETYL STEAROYL STEARATE', 6
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'TRIETHYLHEXANOIN', 7
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', '1,2-HEXANEDIOL', 8
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'POLYMETHYL METHACRYLATE', 9
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'POTASSIUM CETYL PHOSPHATE', 10
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 11
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'BENZOIC ACID', 12
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'C12-20 ALKYL GLUCOSIDE', 13
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'Parfum', 14
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'HYDROXYETHYL ACRYLATE/SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER', 15
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'PHYTOSTEROLS', 16
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'POLYSORBATE 60', 17
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'SCLEROTIUM GUM', 18
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'SODIUM HYDROXIDE', 19
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'SORBITAN ISOSTEARATE', 20
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'SQUALANE', 21
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'Aqua', 22
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'BUTYLENE GLYCOL', 2
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'COCO-CAPRYLATE/CAPRATE', 3
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'VITIS VINIFERA (GRAPE) FRUIT WATER', 4
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'SILICA', 5
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'SQUALANE', 6
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'GLYCERIN', 7
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'TAPIOCA STARCH', 8
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'GLYCERYL STEARATE', 9
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'ISOSTEARYL ISOSTEARATE', 10
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'PALMITOYL GRAPE SEED EXTRACT', 11
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'ALCOHOL DENAT.', 12
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 13
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'CAPRYLYL GLYCOL', 14
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'XANTHAN GUM', 15
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'ENANTIA CHLORANTHA BARK EXTRACT', 16
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'PENTYLENE GLYCOL', 17
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'POTASSIUM CETYL PHOSPHATE', 18
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'VITIS VINIFERA (GRAPE) JUICE', 19
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'TOCOPHEROL', 20
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 21
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'SODIUM PHYTATE', 22
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'CITRIC ACID', 23
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'PELARGONIUM GRAVEOLENS FLOWER OIL', 24
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'SODIUM HYDROXIDE', 25
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'SODIUM CARBOXYMETHYL BETA-GLUCAN', 26
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'MENTHA PIPERITA (PEPPERMINT) OIL', 27
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'CITRAL', 28
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'CYMBOPOGON CITRATUS LEAF OIL', 29
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'SODIUM BENZOATE', 30
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'ROSMARINUS OFFICINALIS (ROSEMARY) LEAF OIL', 31
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'CITRONELLOL', 32
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'MALTODEXTRIN', 33
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'ORTHOSIPHON STAMINEUS EXTRACT', 34
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'POTASSIUM SORBATE', 35
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'LAVANDULA HYBRIDA OIL', 36
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'MELISSA OFFICINALIS LEAF OIL', 37
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'OLEANOLIC ACID', 38
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'GERANIOL', 39
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'LINALOOL', 40
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'LIMONENE', 41
) AS source_list
JOIN products AS p ON p.catalogue_key = source_list.product_key AND p.data_label = 'REAL'
JOIN ingredients AS i ON i.inci_name = source_list.inci
WHERE NOT EXISTS (
    SELECT 1 FROM product_ingredients AS existing
    WHERE existing.product_id = p.id AND existing.ingredient_id = i.id
);

INSERT INTO product_skin_types (product_id, skin_type, source_url, source_statement, checked_on)
SELECT p.id, s.skin_type, p.ingredient_source, s.statement, p.ingredient_source_checked_on
FROM (
    SELECT 'real-bioderma-hydrabio-light-20261206' AS catalogue_key, 'normal' AS skin_type, 'Üretici: normal ve karma ciltler.' AS statement
    UNION ALL SELECT 'real-bioderma-hydrabio-light-20261206', 'combination', 'Üretici: normal ve karma ciltler.'
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'normal', 'Üretici: normal, karma ve hassas ciltler.'
    UNION ALL SELECT 'real-avene-hydrance-light-40ml-20261206', 'combination', 'Üretici: normal, karma ve hassas ciltler.'
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'combination', 'Üretici: karma yağlı cilt; 60 mL sürümü.'
    UNION ALL SELECT 'real-caudalie-vinopure-fluid-60ml-20261206', 'oily', 'Üretici: karma yağlı cilt; 60 mL sürümü.'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-bioderma-hydrabio-light-20261206', 'real-avene-hydrance-light-40ml-20261206', 'real-caudalie-vinopure-fluid-60ml-20261206')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
