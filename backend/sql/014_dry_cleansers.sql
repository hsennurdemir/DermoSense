-- 7 REAL ürün, 2026-12-06 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: dry_cleansers_2026-12-06.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('GLYCERIN', 'REAL'),
('PENTAERYTHRITYL TETRAETHYLHEXANOATE', 'REAL'),
('PROPYLENE GLYCOL', 'REAL'),
('AMMONIUM POLYACRYLOYLDIMETHYL TAURATE', 'REAL'),
('POLYSORBATE 60', 'REAL'),
('CERAMIDE NP', 'REAL'),
('NIACINAMIDE', 'REAL'),
('SODIUM CHLORIDE', 'REAL'),
('COCO-BETAINE', 'REAL'),
('DISODIUM EDTA', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL'),
('PANTHENOL', 'REAL'),
('T-BUTYL ALCOHOL', 'REAL'),
('TOCOPHEROL', 'REAL'),
('PROPANEDIOL', 'REAL'),
('SODIUM COCOYL GLYCINATE', 'REAL'),
('PEG-120 METHYL GLUCOSE DIOLEATE', 'REAL'),
('SODIUM HYDROXIDE', 'REAL'),
('CITRIC ACID', 'REAL'),
('CAPRYLOYL GLYCINE', 'REAL'),
('ACRYLATES COPOLYMER', 'REAL'),
('SODIUM LAURETH SULFATE', 'REAL'),
('LAURYL GLUCOSIDE', 'REAL'),
('PEG-200 HYDROGENATED GLYCERYL PALMATE', 'REAL'),
('PEG-7 GLYCERYL COCOATE', 'REAL'),
('ZINC SULFATE', 'REAL'),
('COPPER SULFATE', 'REAL'),
('POLYSORBATE 20', 'REAL'),
('FRUCTOOLIGOSACCHARIDES', 'REAL'),
('MANNITOL', 'REAL'),
('XYLITOL', 'REAL'),
('RHAMNOSE', 'REAL'),
('SODIUM LAUROYL SARCOSINATE', 'REAL'),
('METHYLPROPANEDIOL', 'REAL'),
('COCO-GLUCOSIDE', 'REAL'),
('GLYCERYL OLEATE', 'REAL'),
('Parfum', 'REAL'),
('XYLITYLGLUCOSIDE', 'REAL'),
('ANHYDROXYLITOL', 'REAL'),
('HYDROGENATED PALM GLYCERIDES CITRATE', 'REAL'),
('Potassium Laureth-4 Carboxylate', 'REAL'),
('Glycerin', 'REAL'),
('Cocamidopropyl Betaine', 'REAL'),
('Lauryl Glucoside', 'REAL'),
('Sodium Cocoyl Isethionate', 'REAL'),
('Saccharide Isomerate', 'REAL'),
('Niacinamide', 'REAL'),
('Sodium Hyaluronate', 'REAL'),
('Sodium Hyaluronate Crosspolymer', 'REAL'),
('Hyaluronic Acid', 'REAL'),
('Hydrolyzed Hyaluronic Acid', 'REAL'),
('Coco-Glucoside', 'REAL'),
('Glyceryl Oleate', 'REAL'),
('Acrylates/C10-30 Alkyl Acrylate Crosspolymer', 'REAL'),
('Isopentyldiol', 'REAL'),
('Sodium Polyglutamate', 'REAL'),
('Propanediol', 'REAL'),
('Propylene Glycol', 'REAL'),
('Hydrolyzed Glycosaminoglycans', 'REAL'),
('Phenoxyethanol', 'REAL'),
('Triethylene Glycol', 'REAL'),
('Benzyl Alcohol', 'REAL'),
('Magnesium Nitrate', 'REAL'),
('Magnesium Chloride', 'REAL'),
('Methylchloroisothiazolinone', 'REAL'),
('Sodium Citrate', 'REAL'),
('Methylisothiazolinone', 'REAL'),
('Ethylhexylglycerin', 'REAL'),
('Tocopherol', 'REAL'),
('Hydrogenated Vegetable Glycerides Citrate', 'REAL'),
('Citric Acid', 'REAL'),
('Stearic Acid', 'REAL'),
('Cetearyl Alcohol', 'REAL'),
('Sodium Chloride', 'REAL'),
('Sodium PCA', 'REAL'),
('Pentylene Glycol', 'REAL'),
('Caprylyl Glycol', 'REAL'),
('Glycol Distearate', 'REAL'),
('Cellulose Gum', 'REAL'),
('Allantoin', 'REAL'),
('Aloe Barbadensis Leaf Juice', 'REAL'),
('Camellia Sinensis Leaf Extract', 'REAL'),
('Glycyrrhiza Glabra Root Extract', 'REAL'),
('Hamamelis Virginiana (Witch Hazel) Extract', 'REAL'),
('Sodium Benzoate', 'REAL'),
('Phragmites Karka Extract', 'REAL'),
('Poria Cocos Extract', 'REAL'),
('AVENE THERMAL SPRING WATER (AVENE AQUA)', 'REAL'),
('HYDROGENATED STARCH HYDROLYSATE', 'REAL'),
('DECYL GLUCOSIDE', 'REAL'),
('SODIUM LAUROYL METHYL ISETHIONATE', 'REAL'),
('CETEARETH-60 MYRISTYL GLYCOL', 'REAL'),
('DISODIUM COCOAMPHODIACETATE', 'REAL'),
('PEG-40 HYDROGENATED CASTOR OIL', 'REAL'),
('ASCORBYL PALMITATE', 'REAL'),
('LAURIC ACID', 'REAL'),
('LECITHIN', 'REAL'),
('PENTYL RHAMNOSIDE', 'REAL'),
('SODIUM BENZOATE', 'REAL'),
('SODIUM GLYCOLATE', 'REAL'),
('SODIUM METHYL ISETHIONATE', 'REAL'),
('TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-lrp-toleriane-caring-wash-200ml-20261206', 'Toleriane Caring Wash Temizleyici Jel 200 mL', 'La Roche-Posay', 'cleanser', 'complete', 'https://www.laroche-posay.com.tr/hassas-ciltler-icin-toleriane-nemlendirici-jel', '2026-12-06', 'AQUA / WATER • GLYCERIN • PENTAERYTHRITYL TETRAETHYLHEXANOATE • PROPYLENE GLYCOL • AMMONIUM POLYACRYLOYLDIMETHYL TAURATE • POLYSORBATE 60 • CERAMIDE NP • NIACINAMIDE • SODIUM CHLORIDE • COCO-BETAINE • DISODIUM EDTA • CAPRYLYL GLYCOL • PANTHENOL • T-BUTYL ALCOHOL • TOCOPHEROL.
Formula code: D189735/2', 'REAL'),
('real-lrp-toleriane-foaming-gel-20261206', 'Toleriane Nemlendiren Jel-Köpük Temizleyici', 'La Roche-Posay', 'cleanser', 'complete', 'https://www.laroche-posay.com.tr/toleriane-foaming-gel-hydrating-purifying-double-cleanser', '2026-12-06', 'AQUA / WATER ● GLYCERIN ● COCO-BETAINE ● PROPANEDIOL ● SODIUM COCOYL GLYCINATE ● PEG-120 METHYL GLUCOSE DIOLEATE ● SODIUM CHLORIDE ● SODIUM HYDROXIDE ● CITRIC ACID ● CERAMIDE NP ● NIACINAMIDE ● DISODIUM EDTA ● CAPRYLOYL GLYCINE ● CAPRYLYL GLYCOL ● ACRYLATES COPOLYMER
Source note: Kaynak sayfasındaki listenin sonundaki boş madde imi ayrıştırmaya dahil edilmedi.', 'REAL'),
('real-bioderma-atoderm-intensive-gel-20261206', 'Atoderm Intensive Foaming Gel — Yüz ve Vücut', 'Bioderma', 'cleanser', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/atoderm/intensive-foaming-gel', '2026-12-06', 'AQUA/WATER/EAU, SODIUM LAURETH SULFATE, LAURYL GLUCOSIDE, PEG-200 HYDROGENATED GLYCERYL PALMATE, DISODIUM EDTA, PEG-7 GLYCERYL COCOATE, SODIUM CHLORIDE, CAPRYLYL GLYCOL, ZINC SULFATE, COPPER SULFATE, SODIUM HYDROXIDE, CITRIC ACID, POLYSORBATE 20, NIACINAMIDE, FRUCTOOLIGOSACCHARIDES, MANNITOL, XYLITOL, RHAMNOSE.
Formula code: BI 730', 'REAL'),
('real-bioderma-atoderm-shower-gel-20261206', 'Atoderm Shower Gel — Yüz ve Vücut', 'Bioderma', 'cleanser', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/atoderm/shower-gel', '2026-12-06', 'AQUA/WATER/EAU, SODIUM LAURETH SULFATE, COCO-BETAINE, SODIUM LAUROYL SARCOSINATE, GLYCERIN, METHYLPROPANEDIOL, SODIUM CHLORIDE, COCO-GLUCOSIDE, GLYCERYL OLEATE, DISODIUM EDTA, CITRIC ACID, FRAGRANCE (PARFUM), CAPRYLOYL GLYCINE, COPPER SULFATE, XYLITYLGLUCOSIDE, ANHYDROXYLITOL, XYLITOL, NIACINAMIDE, FRUCTOOLIGOSACCHARIDES, MANNITOL, TOCOPHEROL, HYDROGENATED PALM GLYCERIDES CITRATE, RHAMNOSE.
Formula code: BI548', 'REAL'),
('real-creamco-hyaluronic-jelly-100ml-20261206', 'Hyaluronic Acid Glow Jelly Cleanser 100 mL', 'Cream Co.', 'cleanser', 'complete', 'https://creamco.com.tr/collections/temizleyici-ve-setleri/products/hyaluronic-acid-glow-jelly-cleanser-100ml', '2026-12-06', 'Aqua, Potassium Laureth-4 Carboxylate, Glycerin, Cocamidopropyl Betaine, Lauryl Glucoside, Sodium Cocoyl Isethionate, Saccharide Isomerate, Niacinamide, Sodium Hyaluronate, Sodium Hyaluronate Crosspolymer, Hyaluronic Acid, Hydrolyzed Hyaluronic Acid, Coco-Glucoside, Glyceryl Oleate, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Isopentyldiol, Sodium Polyglutamate, Propanediol, Propylene Glycol, Hydrolyzed Glycosaminoglycans, Phenoxyethanol, Triethylene Glycol, Benzyl Alcohol, Magnesium Nitrate, Magnesium Chloride, Methylchloroisothiazolinone, Sodium Citrate, Methylisothiazolinone, Ethylhexylglycerin, Tocopherol, Hydrogenated Vegetable Glycerides Citrate, Citric Acid', 'REAL'),
('real-creamco-cream-cleanser-20261206', 'Cream Cleanser — Krem Yüz Temizleyici', 'Cream Co.', 'cleanser', 'complete', 'https://creamco.com.tr/products/cream-cleanser', '2026-12-06', 'Aqua, Sodium Cocoyl Isethionate, Glycerin, Stearic Acid, Cetearyl Alcohol, Isopentyldiol, Lauryl Glucoside, Sodium Chloride, Sodium PCA, Coco-Glucoside, Pentylene Glycol, Caprylyl Glycol, Glycol Distearate, Cocamidopropyl Betaine, Cellulose Gum, Allantoin, Propylene Glycol, Ethylhexylglycerin, Aloe Barbadensis Leaf Juice, Camellia Sinensis Leaf Extract, Glycyrrhiza Glabra Root Extract, Hamamelis Virginiana (Witch Hazel) Extract, Sodium Benzoate, Sodium Citrate, Phragmites Karka Extract, Poria Cocos Extract, Citric Acid', 'REAL'),
('real-avene-trixera-cleanser-us-20261206', 'TriXera Nutrition Nutri-Fluid Cleanser — ABD Formülü', 'Avène', 'cleanser', 'complete', 'https://www.aveneusa.com/skin-care/trixera-nutrition-nutri-fluid-cleanser', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA), WATER (AQUA), GLYCERIN, HYDROGENATED STARCH HYDROLYSATE, DECYL GLUCOSIDE, SODIUM LAUROYL METHYL ISETHIONATE, CETEARETH-60 MYRISTYL GLYCOL, DISODIUM COCOAMPHODIACETATE, POLYSORBATE 20, PEG-40 HYDROGENATED CASTOR OIL, COCO-GLUCOSIDE, GLYCERYL OLEATE, ASCORBYL PALMITATE, CAPRYLYL GLYCOL, CITRIC ACID, FRAGRANCE (PARFUM), HYDROGENATED PALM GLYCERIDES CITRATE, LAURIC ACID, LECITHIN, PENTYL RHAMNOSIDE, SODIUM BENZOATE, SODIUM CHLORIDE, SODIUM GLYCOLATE, SODIUM METHYL ISETHIONATE, TOCOPHEROL, TRISODIUM ETHYLENEDIAMINE DISUCCINATE
Source note: Kaynak pazarı: ABD. SKU P0001150. Üretici ABD sayfası ürünün satıştan kaldırıldığını belirtir. Türkiye ambalajı/formülü doğrulanmadı; Türkiye ürünüyle otomatik eşlenmemelidir.', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'PENTAERYTHRITYL TETRAETHYLHEXANOATE', 3
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'PROPYLENE GLYCOL', 4
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'AMMONIUM POLYACRYLOYLDIMETHYL TAURATE', 5
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'POLYSORBATE 60', 6
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'CERAMIDE NP', 7
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'NIACINAMIDE', 8
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'SODIUM CHLORIDE', 9
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'COCO-BETAINE', 10
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'DISODIUM EDTA', 11
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'CAPRYLYL GLYCOL', 12
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'PANTHENOL', 13
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'T-BUTYL ALCOHOL', 14
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'TOCOPHEROL', 15
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'COCO-BETAINE', 3
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'PROPANEDIOL', 4
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'SODIUM COCOYL GLYCINATE', 5
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'PEG-120 METHYL GLUCOSE DIOLEATE', 6
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'SODIUM CHLORIDE', 7
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'SODIUM HYDROXIDE', 8
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'CITRIC ACID', 9
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'CERAMIDE NP', 10
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'NIACINAMIDE', 11
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'DISODIUM EDTA', 12
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'CAPRYLOYL GLYCINE', 13
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'CAPRYLYL GLYCOL', 14
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'ACRYLATES COPOLYMER', 15
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'SODIUM LAURETH SULFATE', 2
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'LAURYL GLUCOSIDE', 3
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'PEG-200 HYDROGENATED GLYCERYL PALMATE', 4
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'DISODIUM EDTA', 5
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'PEG-7 GLYCERYL COCOATE', 6
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'SODIUM CHLORIDE', 7
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'CAPRYLYL GLYCOL', 8
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'ZINC SULFATE', 9
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'COPPER SULFATE', 10
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'SODIUM HYDROXIDE', 11
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'CITRIC ACID', 12
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'POLYSORBATE 20', 13
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'NIACINAMIDE', 14
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'FRUCTOOLIGOSACCHARIDES', 15
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'MANNITOL', 16
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'XYLITOL', 17
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'RHAMNOSE', 18
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'SODIUM LAURETH SULFATE', 2
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'COCO-BETAINE', 3
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'SODIUM LAUROYL SARCOSINATE', 4
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'GLYCERIN', 5
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'METHYLPROPANEDIOL', 6
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'SODIUM CHLORIDE', 7
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'COCO-GLUCOSIDE', 8
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'GLYCERYL OLEATE', 9
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'DISODIUM EDTA', 10
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'CITRIC ACID', 11
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'Parfum', 12
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'CAPRYLOYL GLYCINE', 13
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'COPPER SULFATE', 14
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'XYLITYLGLUCOSIDE', 15
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'ANHYDROXYLITOL', 16
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'XYLITOL', 17
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'NIACINAMIDE', 18
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'FRUCTOOLIGOSACCHARIDES', 19
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'MANNITOL', 20
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'TOCOPHEROL', 21
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'HYDROGENATED PALM GLYCERIDES CITRATE', 22
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'RHAMNOSE', 23
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Potassium Laureth-4 Carboxylate', 2
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Glycerin', 3
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Cocamidopropyl Betaine', 4
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Lauryl Glucoside', 5
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Sodium Cocoyl Isethionate', 6
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Saccharide Isomerate', 7
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Niacinamide', 8
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Sodium Hyaluronate', 9
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Sodium Hyaluronate Crosspolymer', 10
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Hyaluronic Acid', 11
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Hydrolyzed Hyaluronic Acid', 12
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Coco-Glucoside', 13
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Glyceryl Oleate', 14
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Acrylates/C10-30 Alkyl Acrylate Crosspolymer', 15
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Isopentyldiol', 16
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Sodium Polyglutamate', 17
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Propanediol', 18
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Propylene Glycol', 19
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Hydrolyzed Glycosaminoglycans', 20
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Phenoxyethanol', 21
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Triethylene Glycol', 22
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Benzyl Alcohol', 23
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Magnesium Nitrate', 24
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Magnesium Chloride', 25
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Methylchloroisothiazolinone', 26
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Sodium Citrate', 27
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Methylisothiazolinone', 28
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Ethylhexylglycerin', 29
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Tocopherol', 30
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Hydrogenated Vegetable Glycerides Citrate', 31
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'Citric Acid', 32
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Sodium Cocoyl Isethionate', 2
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Glycerin', 3
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Stearic Acid', 4
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Cetearyl Alcohol', 5
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Isopentyldiol', 6
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Lauryl Glucoside', 7
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Sodium Chloride', 8
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Sodium PCA', 9
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Coco-Glucoside', 10
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Pentylene Glycol', 11
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Caprylyl Glycol', 12
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Glycol Distearate', 13
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Cocamidopropyl Betaine', 14
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Cellulose Gum', 15
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Allantoin', 16
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Propylene Glycol', 17
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Ethylhexylglycerin', 18
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Aloe Barbadensis Leaf Juice', 19
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Camellia Sinensis Leaf Extract', 20
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Glycyrrhiza Glabra Root Extract', 21
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Hamamelis Virginiana (Witch Hazel) Extract', 22
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Sodium Benzoate', 23
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Sodium Citrate', 24
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Phragmites Karka Extract', 25
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Poria Cocos Extract', 26
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'Citric Acid', 27
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'Aqua', 2
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'GLYCERIN', 3
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'HYDROGENATED STARCH HYDROLYSATE', 4
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'DECYL GLUCOSIDE', 5
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'SODIUM LAUROYL METHYL ISETHIONATE', 6
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'CETEARETH-60 MYRISTYL GLYCOL', 7
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'DISODIUM COCOAMPHODIACETATE', 8
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'POLYSORBATE 20', 9
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'PEG-40 HYDROGENATED CASTOR OIL', 10
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'COCO-GLUCOSIDE', 11
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'GLYCERYL OLEATE', 12
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'ASCORBYL PALMITATE', 13
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'CAPRYLYL GLYCOL', 14
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'CITRIC ACID', 15
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'Parfum', 16
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'HYDROGENATED PALM GLYCERIDES CITRATE', 17
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'LAURIC ACID', 18
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'LECITHIN', 19
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'PENTYL RHAMNOSIDE', 20
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'SODIUM BENZOATE', 21
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'SODIUM CHLORIDE', 22
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'SODIUM GLYCOLATE', 23
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'SODIUM METHYL ISETHIONATE', 24
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'TOCOPHEROL', 25
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 26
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
    SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206' AS catalogue_key, 'dry' AS skin_type, 'Üretici: normalden kuruya dönük hassas ciltler; yüz temizliği.' AS statement
    UNION ALL SELECT 'real-lrp-toleriane-caring-wash-200ml-20261206', 'normal', 'Üretici: normalden kuruya dönük hassas ciltler; yüz temizliği.'
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'dry', 'Üretici: hassas ciltler dahil tüm cilt tipleri; yüz ve boyun.'
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'normal', 'Üretici: hassas ciltler dahil tüm cilt tipleri; yüz ve boyun.'
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'combination', 'Üretici: hassas ciltler dahil tüm cilt tipleri; yüz ve boyun.'
    UNION ALL SELECT 'real-lrp-toleriane-foaming-gel-20261206', 'oily', 'Üretici: hassas ciltler dahil tüm cilt tipleri; yüz ve boyun.'
    UNION ALL SELECT 'real-bioderma-atoderm-intensive-gel-20261206', 'dry', 'Üretici: çok kuru ve atopi eğilimli ciltler; yüz ve vücut.'
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'dry', 'Üretici: normal ve kuru ciltler; kuru ve hassas ciltler için yüz ve vücut temizliği.'
    UNION ALL SELECT 'real-bioderma-atoderm-shower-gel-20261206', 'normal', 'Üretici: normal ve kuru ciltler; kuru ve hassas ciltler için yüz ve vücut temizliği.'
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'dry', 'Üretici: tüm cilt tipleri; jelden köpüğe dönüşen yüz temizleyici.'
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'normal', 'Üretici: tüm cilt tipleri; jelden köpüğe dönüşen yüz temizleyici.'
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'combination', 'Üretici: tüm cilt tipleri; jelden köpüğe dönüşen yüz temizleyici.'
    UNION ALL SELECT 'real-creamco-hyaluronic-jelly-100ml-20261206', 'oily', 'Üretici: tüm cilt tipleri; jelden köpüğe dönüşen yüz temizleyici.'
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'dry', 'Üretici: hassas ciltler dahil tüm cilt tipleri; krem formunda yüz temizleyici.'
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'normal', 'Üretici: hassas ciltler dahil tüm cilt tipleri; krem formunda yüz temizleyici.'
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'combination', 'Üretici: hassas ciltler dahil tüm cilt tipleri; krem formunda yüz temizleyici.'
    UNION ALL SELECT 'real-creamco-cream-cleanser-20261206', 'oily', 'Üretici: hassas ciltler dahil tüm cilt tipleri; krem formunda yüz temizleyici.'
    UNION ALL SELECT 'real-avene-trixera-cleanser-us-20261206', 'dry', 'Üretici ABD sayfası: kuru ve çok kuru hassas ciltler; yüz ve vücut.'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-lrp-toleriane-caring-wash-200ml-20261206', 'real-lrp-toleriane-foaming-gel-20261206', 'real-bioderma-atoderm-intensive-gel-20261206', 'real-bioderma-atoderm-shower-gel-20261206', 'real-creamco-hyaluronic-jelly-100ml-20261206', 'real-creamco-cream-cleanser-20261206', 'real-avene-trixera-cleanser-us-20261206')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
