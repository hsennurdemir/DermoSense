-- 5 REAL ürün, 2026-11-30 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: dry_sensitive_batch_2026-11-30.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('GLYCERIN', 'REAL'),
('COCO-CAPRYLATE/CAPRATE', 'REAL'),
('SQUALANE', 'REAL'),
('ETHYL OLEATE', 'REAL'),
('CETEARYL ALCOHOL', 'REAL'),
('BUTYROSPERMUM PARKII (SHEA) BUTTER EXTRACT', 'REAL'),
('VITIS VINIFERA (GRAPE) FRUIT WATER', 'REAL'),
('POTASSIUM CETYL PHOSPHATE', 'REAL'),
('PALMITOYL GRAPE SEED EXTRACT', 'REAL'),
('CETEARYL WHEAT STRAW GLYCOSIDES', 'REAL'),
('CETEARYL GLUCOSIDE', 'REAL'),
('HYDROGENATED CASTOR OIL/SEBACIC ACID COPOLYMER', 'REAL'),
('HYDROGENATED OLIVE OIL STEARYL ESTERS', 'REAL'),
('CARBOMER', 'REAL'),
('TOCOPHERYL ACETATE', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL'),
('POTASSIUM SORBATE', 'REAL'),
('HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 'REAL'),
('SODIUM HYDROXIDE', 'REAL'),
('TOCOPHEROL', 'REAL'),
('VITIS VINIFERA (GRAPE) JUICE', 'REAL'),
('CITRIC ACID', 'REAL'),
('SODIUM HYALURONATE', 'REAL'),
('SODIUM BENZOATE', 'REAL'),
('Parfum', 'REAL'),
('DECYL GLUCOSIDE', 'REAL'),
('DISODIUM COCOYL GLUTAMATE', 'REAL'),
('PROPANEDIOL', 'REAL'),
('PANTHENOL', 'REAL'),
('ACACIA SENEGAL GUM', 'REAL'),
('SUCROSE COCOATE', 'REAL'),
('XANTHAN GUM', 'REAL'),
('GLYCERYL CAPRYLATE/CAPRATE', 'REAL'),
('ALOE BARBADENSIS LEAF JUICE POWDER', 'REAL'),
('CAPRYLIC/CAPRIC TRIGLYCERIDE', 'REAL'),
('CETYL ALCOHOL', 'REAL'),
('CETEARETH-20', 'REAL'),
('PETROLATUM', 'REAL'),
('POTASSIUM PHOSPHATE', 'REAL'),
('CERAMIDE NP', 'REAL'),
('CERAMIDE AP', 'REAL'),
('CERAMIDE EOP', 'REAL'),
('DIMETHICONE', 'REAL'),
('BEHENTRIMONIUM METHOSULFATE', 'REAL'),
('SODIUM LAUROYL LACTYLATE', 'REAL'),
('CHOLESTEROL', 'REAL'),
('PHENOXYETHANOL', 'REAL'),
('DISODIUM EDTA', 'REAL'),
('DIPOTASSIUM PHOSPHATE', 'REAL'),
('PHYTOSPHINGOSINE', 'REAL'),
('ETHYLHEXYLGLYCERIN', 'REAL'),
('PEG-40 STEARATE', 'REAL'),
('STEARYL ALCOHOL', 'REAL'),
('GLYCERYL STEARATE', 'REAL'),
('POLYSORBATE 20', 'REAL'),
('Homosalate', 'REAL'),
('Alcohol Denat.', 'REAL'),
('Butyl Methoxydibenzoylmethane', 'REAL'),
('Ethylhexyl Salicylate', 'REAL'),
('Butylene Glycol Dicaprylate/Dicaprate', 'REAL'),
('Ethylhexyl Triazone', 'REAL'),
('Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 'REAL'),
('Cyclomethicone', 'REAL'),
('Phenylbenzimidazole Sulfonic Acid', 'REAL'),
('Silica', 'REAL'),
('Tapioca Starch', 'REAL'),
('Behenyl Alcohol', 'REAL'),
('Cetearyl Alcohol', 'REAL'),
('Methylpropanediol', 'REAL'),
('Glycerin', 'REAL'),
('Glycyrrhiza Inflata Root Extract', 'REAL'),
('Tocopheryl Acetate', 'REAL'),
('Sodium Stearoyl Glutamate', 'REAL'),
('Xanthan Gum', 'REAL'),
('Carbomer', 'REAL'),
('Acrylates/C10-30 Alkyl Acrylate Crosspolymer', 'REAL'),
('Sodium Chloride', 'REAL'),
('Sodium Hydroxide', 'REAL'),
('Dimethicone', 'REAL'),
('Trisodium EDTA', 'REAL'),
('Caprylyl Glycol', 'REAL'),
('Ethylhexylglycerin', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-caudalie-vinohydra-rich-50ml-20261130', 'VinoHydra Yoğun Nemlendirici Bakım Kremi 50 mL', 'Caudalie', 'moisturizer', 'complete', 'https://tr.caudalie.com/p/435/sos-yogun-nemlendirici-bakim-kremi-vinohydra-335.html', '2026-11-30', 'AQUA/WATER/EAU, GLYCERIN, COCO-CAPRYLATE/CAPRATE, SQUALANE, ETHYL OLEATE, CETEARYL ALCOHOL, BUTYROSPERMUM PARKII (SHEA) BUTTER EXTRACT, VITIS VINIFERA (GRAPE) FRUIT WATER, POTASSIUM CETYL PHOSPHATE, PALMITOYL GRAPE SEED EXTRACT, CETEARYL WHEAT STRAW GLYCOSIDES, CETEARYL GLUCOSIDE, HYDROGENATED CASTOR OIL/SEBACIC ACID COPOLYMER, HYDROGENATED OLIVE OIL STEARYL ESTERS, CARBOMER, TOCOPHERYL ACETATE, CAPRYLYL GLYCOL, POTASSIUM SORBATE, HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL, SODIUM HYDROXIDE, TOCOPHEROL, VITIS VINIFERA (GRAPE) JUICE, CITRIC ACID, SODIUM HYALURONATE, SODIUM BENZOATE, PARFUM (FRAGRANCE).
Formula code: 392/003', 'REAL'),
('real-caudalie-vinohydra-cleanser-150ml-20261130', 'VinoHydra Nemlendirici Temizleme Jeli 150 mL', 'Caudalie', 'cleanser', 'complete', 'https://tr.caudalie.com/p/467/nemlendirici-temizleme-jeli-vinohydra-467.html', '2026-11-30', 'AQUA/WATER/EAU, DECYL GLUCOSIDE, GLYCERIN, DISODIUM COCOYL GLUTAMATE, PROPANEDIOL, VITIS VINIFERA (GRAPE) FRUIT WATER, PANTHENOL, ACACIA SENEGAL GUM, SUCROSE COCOATE, XANTHAN GUM, CITRIC ACID, CAPRYLYL GLYCOL, GLYCERYL CAPRYLATE/CAPRATE, POTASSIUM SORBATE, SODIUM BENZOATE, ALOE BARBADENSIS LEAF JUICE POWDER, VITIS VINIFERA (GRAPE) JUICE, SODIUM HYALURONATE, PARFUM (FRAGRANCE).
Formula code: 396/011', 'REAL'),
('real-cerave-moisturizing-cream-20261130', 'Nemlendirici Krem', 'CeraVe', 'moisturizer', 'complete', 'https://www.cerave.com.tr/cilt-bakimi/nemlendirici-krem', '2026-11-30', 'AQUA/WATER, GLYCERIN, CETEARYL ALCOHOL, CAPRYLIC/CAPRIC TRIGLYCERIDE, CETYL ALCOHOL, CETEARETH-20, PETROLATUM, POTASSIUM PHOSPHATE, CERAMIDE NP, CERAMIDE AP, CERAMIDE EOP, CARBOMER, DIMETHICONE, BEHENTRIMONIUM METHOSULFATE, SODIUM LAUROYL LACTYLATE, SODIUM HYALURONATE, CHOLESTEROL, PHENOXYETHANOL, DISODIUM EDTA, DIPOTASSIUM PHOSPHATE, TOCOPHEROL, PHYTOSPHINGOSINE, XANTHAN GUM, ETHYLHEXYLGLYCERIN.
Formula code: D213768/2', 'REAL'),
('real-cerave-hydrating-cleanser-20261130', 'Nemlendiren Temizleyici', 'CeraVe', 'cleanser', 'complete', 'https://www.cerave.com.tr/cilt-bakimi/nemlendiren-yuz-temizleyici', '2026-11-30', 'AQUA/WATER, GLYCERIN, CETEARYL ALCOHOL, PEG-40 STEARATE, STEARYL ALCOHOL, POTASSIUM PHOSPHATE, CERAMIDE NP, CERAMIDE AP, CERAMIDE EOP, CARBOMER, GLYCERYL STEARATE, BEHENTRIMONIUM METHOSULFATE, SODIUM LAUROYL LACTYLATE, SODIUM HYALURONATE, CHOLESTEROL, PHENOXYETHANOL, DISODIUM EDTA, DIPOTASSIUM PHOSPHATE, TOCOPHEROL, PHYTOSPHINGOSINE, XANTHAN GUM, CETYL ALCOHOL, POLYSORBATE 20, ETHYLHEXYLGLYCERIN.', 'REAL'),
('real-nivea-sensitive-face-spf50-50ml-20261130', 'Sun Hassas Yatıştıran Nemlendirici Yüz Güneş Kremi SPF50 50 mL', 'Nivea', 'sunscreen', 'complete', 'https://www.nivea.com.tr/urunler/nivea-sun-hassas-yat%C4%B1%C5%9Ft%C4%B1ran-nemlendirici-yuez-guene%C5%9F-kremi-spf50-40059006121750082.html', '2026-11-30', 'Aqua, Homosalate, Alcohol Denat., Butyl Methoxydibenzoylmethane, Ethylhexyl Salicylate, Butylene Glycol Dicaprylate/Dicaprate, Ethylhexyl Triazone, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Cyclomethicone, Phenylbenzimidazole Sulfonic Acid, Silica, Tapioca Starch, Behenyl Alcohol, Cetearyl Alcohol, Methylpropanediol, Glycerin, Glycyrrhiza Inflata Root Extract, Tocopheryl Acetate, Sodium Stearoyl Glutamate, Xanthan Gum, Carbomer, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Sodium Chloride, Sodium Hydroxide, Dimethicone, Trisodium EDTA, Caprylyl Glycol, Ethylhexylglycerin.', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-caudalie-vinohydra-rich-50ml-20261130' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'GLYCERIN', 2
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'COCO-CAPRYLATE/CAPRATE', 3
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'SQUALANE', 4
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'ETHYL OLEATE', 5
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'CETEARYL ALCOHOL', 6
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'BUTYROSPERMUM PARKII (SHEA) BUTTER EXTRACT', 7
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'VITIS VINIFERA (GRAPE) FRUIT WATER', 8
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'POTASSIUM CETYL PHOSPHATE', 9
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'PALMITOYL GRAPE SEED EXTRACT', 10
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'CETEARYL WHEAT STRAW GLYCOSIDES', 11
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'CETEARYL GLUCOSIDE', 12
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'HYDROGENATED CASTOR OIL/SEBACIC ACID COPOLYMER', 13
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'HYDROGENATED OLIVE OIL STEARYL ESTERS', 14
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'CARBOMER', 15
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'TOCOPHERYL ACETATE', 16
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'CAPRYLYL GLYCOL', 17
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'POTASSIUM SORBATE', 18
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 19
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'SODIUM HYDROXIDE', 20
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'TOCOPHEROL', 21
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'VITIS VINIFERA (GRAPE) JUICE', 22
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'CITRIC ACID', 23
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'SODIUM HYALURONATE', 24
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'SODIUM BENZOATE', 25
    UNION ALL SELECT 'real-caudalie-vinohydra-rich-50ml-20261130', 'Parfum', 26
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'Aqua', 1
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'DECYL GLUCOSIDE', 2
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'GLYCERIN', 3
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'DISODIUM COCOYL GLUTAMATE', 4
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'PROPANEDIOL', 5
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'VITIS VINIFERA (GRAPE) FRUIT WATER', 6
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'PANTHENOL', 7
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'ACACIA SENEGAL GUM', 8
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'SUCROSE COCOATE', 9
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'XANTHAN GUM', 10
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'CITRIC ACID', 11
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'CAPRYLYL GLYCOL', 12
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'GLYCERYL CAPRYLATE/CAPRATE', 13
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'POTASSIUM SORBATE', 14
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'SODIUM BENZOATE', 15
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'ALOE BARBADENSIS LEAF JUICE POWDER', 16
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'VITIS VINIFERA (GRAPE) JUICE', 17
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'SODIUM HYALURONATE', 18
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'Parfum', 19
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'Aqua', 1
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'GLYCERIN', 2
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'CETEARYL ALCOHOL', 3
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 4
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'CETYL ALCOHOL', 5
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'CETEARETH-20', 6
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'PETROLATUM', 7
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'POTASSIUM PHOSPHATE', 8
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'CERAMIDE NP', 9
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'CERAMIDE AP', 10
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'CERAMIDE EOP', 11
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'CARBOMER', 12
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'DIMETHICONE', 13
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'BEHENTRIMONIUM METHOSULFATE', 14
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'SODIUM LAUROYL LACTYLATE', 15
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'SODIUM HYALURONATE', 16
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'CHOLESTEROL', 17
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'PHENOXYETHANOL', 18
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'DISODIUM EDTA', 19
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'DIPOTASSIUM PHOSPHATE', 20
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'TOCOPHEROL', 21
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'PHYTOSPHINGOSINE', 22
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'XANTHAN GUM', 23
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'ETHYLHEXYLGLYCERIN', 24
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'Aqua', 1
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'GLYCERIN', 2
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'CETEARYL ALCOHOL', 3
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'PEG-40 STEARATE', 4
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'STEARYL ALCOHOL', 5
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'POTASSIUM PHOSPHATE', 6
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'CERAMIDE NP', 7
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'CERAMIDE AP', 8
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'CERAMIDE EOP', 9
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'CARBOMER', 10
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'GLYCERYL STEARATE', 11
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'BEHENTRIMONIUM METHOSULFATE', 12
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'SODIUM LAUROYL LACTYLATE', 13
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'SODIUM HYALURONATE', 14
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'CHOLESTEROL', 15
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'PHENOXYETHANOL', 16
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'DISODIUM EDTA', 17
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'DIPOTASSIUM PHOSPHATE', 18
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'TOCOPHEROL', 19
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'PHYTOSPHINGOSINE', 20
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'XANTHAN GUM', 21
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'CETYL ALCOHOL', 22
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'POLYSORBATE 20', 23
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'ETHYLHEXYLGLYCERIN', 24
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Aqua', 1
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Homosalate', 2
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Alcohol Denat.', 3
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Butyl Methoxydibenzoylmethane', 4
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Ethylhexyl Salicylate', 5
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Butylene Glycol Dicaprylate/Dicaprate', 6
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Ethylhexyl Triazone', 7
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 8
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Cyclomethicone', 9
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Phenylbenzimidazole Sulfonic Acid', 10
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Silica', 11
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Tapioca Starch', 12
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Behenyl Alcohol', 13
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Cetearyl Alcohol', 14
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Methylpropanediol', 15
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Glycerin', 16
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Glycyrrhiza Inflata Root Extract', 17
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Tocopheryl Acetate', 18
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Sodium Stearoyl Glutamate', 19
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Xanthan Gum', 20
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Carbomer', 21
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Acrylates/C10-30 Alkyl Acrylate Crosspolymer', 22
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Sodium Chloride', 23
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Sodium Hydroxide', 24
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Dimethicone', 25
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Trisodium EDTA', 26
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Caprylyl Glycol', 27
    UNION ALL SELECT 'real-nivea-sensitive-face-spf50-50ml-20261130', 'Ethylhexylglycerin', 28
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
    SELECT 'real-caudalie-vinohydra-rich-50ml-20261130' AS catalogue_key, 'dry' AS skin_type, 'Üretici: kuru/çok kuru ve hassas ciltler.' AS statement
    UNION ALL SELECT 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'dry', 'Üretici: kuru ve hassas ciltler için formüle edilmiştir.'
    UNION ALL SELECT 'real-cerave-moisturizing-cream-20261130', 'dry', 'Üretici: kuru ve çok kuru yüz/vücut ciltleri; hassas ciltlere uygun.'
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'normal', 'Üretici ürün sayfası: normal/kuruya dönük ciltler. Hassas cilt bilgisi ayrıca resmî sampling sayfasında belirtilmiştir.'
    UNION ALL SELECT 'real-cerave-hydrating-cleanser-20261130', 'dry', 'Üretici ürün sayfası: normal/kuruya dönük ciltler. Hassas cilt bilgisi ayrıca resmî sampling sayfasında belirtilmiştir.'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-caudalie-vinohydra-rich-50ml-20261130', 'real-caudalie-vinohydra-cleanser-150ml-20261130', 'real-cerave-moisturizing-cream-20261130', 'real-cerave-hydrating-cleanser-20261130', 'real-nivea-sensitive-face-spf50-50ml-20261130')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
