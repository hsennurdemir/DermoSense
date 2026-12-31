-- 7 REAL ürün, 2026-12-06 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: dry_moisturizers_2026-12-06.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('GLYCERIN', 'REAL'),
('CAPRYLIC/CAPRIC TRIGLYCERIDE', 'REAL'),
('CETEARYL ALCOHOL', 'REAL'),
('CETYL ALCOHOL', 'REAL'),
('DIMETHICONE', 'REAL'),
('PHENOXYETHANOL', 'REAL'),
('POLYSORBATE 20', 'REAL'),
('CETEARETH-20', 'REAL'),
('BEHENTRIMONIUM METHOSULFATE', 'REAL'),
('POLYGLYCERYL-3 DIISOSTEARATE', 'REAL'),
('SODIUM LAUROYL LACTYLATE', 'REAL'),
('ETHYLHEXYLGLYCERIN', 'REAL'),
('POTASSIUM PHOSPHATE', 'REAL'),
('DISODIUM EDTA', 'REAL'),
('DIPOTASSIUM PHOSPHATE', 'REAL'),
('CERAMIDE NP', 'REAL'),
('CERAMIDE AP', 'REAL'),
('PHYTOSPHINGOSINE', 'REAL'),
('CHOLESTEROL', 'REAL'),
('XANTHAN GUM', 'REAL'),
('CARBOMER', 'REAL'),
('SODIUM HYALURONATE', 'REAL'),
('TOCOPHEROL', 'REAL'),
('CERAMIDE EOP', 'REAL'),
('ISOCETYL STEARATE', 'REAL'),
('COCO-CAPRYLATE/CAPRATE', 'REAL'),
('SQUALANE', 'REAL'),
('Butyrospermum Parkii (Shea) Butter', 'REAL'),
('PROPANEDIOL', 'REAL'),
('ALUMINUM STARCH OCTENYLSUCCINATE', 'REAL'),
('GLYCERYL STEARATE', 'REAL'),
('PENTYLENE GLYCOL', 'REAL'),
('PEG-100 STEARATE', 'REAL'),
('NIACINAMIDE', 'REAL'),
('SODIUM HYDROXIDE', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL'),
('CITRIC ACID', 'REAL'),
('ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 'REAL'),
('AVENE THERMAL SPRING WATER (AVENE AQUA)', 'REAL'),
('Paraffinum Liquidum', 'REAL'),
('ISOHEXADECANE', 'REAL'),
('CARTHAMUS TINCTORIUS (SAFFLOWER) SEED OIL (CARTHAMUS TINCTORIUS SEED OIL)', 'REAL'),
('ISOCETYL STEAROYL STEARATE', 'REAL'),
('TRIETHYLHEXANOIN', 'REAL'),
('1,2-HEXANEDIOL', 'REAL'),
('CETEARYL GLUCOSIDE', 'REAL'),
('BENZOIC ACID', 'REAL'),
('Parfum', 'REAL'),
('PHYTOSTEROLS', 'REAL'),
('POLYACRYLATE-13', 'REAL'),
('POLYISOBUTENE', 'REAL'),
('SORBITAN ISOSTEARATE', 'REAL'),
('CITRUS LIMON (LEMON) PEEL POWDER (CITRUS LIMON PEEL POWDER)', 'REAL'),
('DIUTAN GUM (SPHINGOMONAS FERMENT EXTRACT)', 'REAL'),
('SCLEROTIUM GUM', 'REAL'),
('ISODODECANE', 'REAL'),
('CYCLOPENTASILOXANE', 'REAL'),
('PROPYLENE GLYCOL DICAPRYLATE/DICAPRATE', 'REAL'),
('XYLITOL', 'REAL'),
('CETYL PALMITATE', 'REAL'),
('HYDROGENATED POLYDECENE', 'REAL'),
('TRIDECYL TRIMELLITATE', 'REAL'),
('ARACHIDYL ALCOHOL', 'REAL'),
('POLYMETHYLSILSESQUIOXANE', 'REAL'),
('GLYCERYL DIBEHENATE', 'REAL'),
('BEHENYL ALCOHOL', 'REAL'),
('HDI/TRIMETHYLOL HEXYLLACTONE CROSSPOLYMER', 'REAL'),
('TRIBEHENIN', 'REAL'),
('DIMETHICONE/VINYL DIMETHICONE CROSSPOLYMER', 'REAL'),
('TOCOPHERYL ACETATE', 'REAL'),
('ARACHIDYL GLUCOSIDE', 'REAL'),
('HYDROXYETHYL ACRYLATE/SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER', 'REAL'),
('GLYCERYL BEHENATE', 'REAL'),
('SALICYLIC ACID', 'REAL'),
('MANNITOL', 'REAL'),
('HEXYLDECANOL', 'REAL'),
('POLYSORBATE 60', 'REAL'),
('RHAMNOSE', 'REAL'),
('HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 'REAL'),
('PYRUS MALUS (APPLE) SEED EXTRACT', 'REAL'),
('BRASSICA CAMPESTRIS (RAPESEED) STEROLS', 'REAL'),
('BRASSICA CAMPESTRIS (RAPESEED) SEED OIL', 'REAL'),
('SODIUM POLYACRYLATE', 'REAL'),
('1,2-Hexanediol', 'REAL'),
('SODIUM CITRATE', 'REAL'),
('XYLITYLGLUCOSIDE', 'REAL'),
('ANHYDROXYLITOL', 'REAL'),
('GLUCOSE', 'REAL'),
('FRUCTOOLIGOSACCHARIDES', 'REAL'),
('LAMINARIA OCHROLEUCA EXTRACT', 'REAL'),
('Glycerin', 'REAL'),
('Squalane', 'REAL'),
('Propanediol', 'REAL'),
('Xylitylglucoside', 'REAL'),
('Saccharide Isomerate', 'REAL'),
('Bisabolol', 'REAL'),
('Propylene Glycol Dibenzoate', 'REAL'),
('Isostearyl Alcohol', 'REAL'),
('Pentylene Glycol', 'REAL'),
('Caprylyl Glycol', 'REAL'),
('Acrylates/C10-30 Alkyl Acrylate Crosspolymer', 'REAL'),
('Anhydroxylitol', 'REAL'),
('Sodium Acrylates Copolymer', 'REAL'),
('Beta-Glucan', 'REAL'),
('Calendula Officinalis Flower Oil', 'REAL'),
('Xylitol', 'REAL'),
('Lecithin', 'REAL'),
('Sodium Hydroxide', 'REAL'),
('Ethylhexylglycerin', 'REAL'),
('Avena Sativa Kernel Extract', 'REAL'),
('Citric Acid', 'REAL'),
('Humulus Lupulus (Hops) Extract', 'REAL'),
('Hydrolyzed Glycosaminoglycans', 'REAL'),
('Ceramide 3', 'REAL'),
('Sodium Hyaluronate', 'REAL'),
('Sodium Citrate', 'REAL'),
('Hydrolyzed Hyaluronic Acid', 'REAL'),
('Hyaluronic Acid', 'REAL'),
('Sodium Hyaluronate Crosspolymer', 'REAL'),
('Terminalia Chebula Fruit Extract', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-cerave-lotion-20261206', 'Nemlendirici Losyon', 'CeraVe', 'moisturizer', 'complete', 'https://www.cerave.com.tr/cilt-bakimi/gunluk-nemlendirici-losyon', '2026-12-06', 'AQUA/WATER, GLYCERIN, CAPRYLIC/CAPRIC TRIGLYCERIDE, CETEARYL ALCOHOL, CETYL ALCOHOL, DIMETHICONE, PHENOXYETHANOL, POLYSORBATE 20, CETEARETH-20, BEHENTRIMONIUM METHOSULFATE, POLYGLYCERYL-3 DIISOSTEARATE, SODIUM LAUROYL LACTYLATE, ETHYLHEXYLGLYCERIN, POTASSIUM PHOSPHATE, DISODIUM EDTA, DIPOTASSIUM PHOSPHATE, CERAMIDE NP, CERAMIDE AP, PHYTOSPHINGOSINE, CHOLESTEROL, XANTHAN GUM, CARBOMER, SODIUM HYALURONATE, TOCOPHEROL, CERAMIDE EOP.
Formula code: D213778/1', 'REAL'),
('real-lrp-toleriane-sensitive-riche-40ml-20261206', 'Toleriane Sensitive Riche Nemlendirici 40 mL', 'La Roche-Posay', 'moisturizer', 'complete', 'https://www.laroche-posay.com.tr/toleriane-sensitive-riche-nemlendirici', '2026-12-06', 'AQUA / WATER • ISOCETYL STEARATE • COCO-CAPRYLATE/CAPRATE • SQUALANE • BUTYROSPERMUM PARKII BUTTER / SHEA BUTTER • GLYCERIN • PROPANEDIOL • CETYL ALCOHOL • ALUMINUM STARCH OCTENYLSUCCINATE • GLYCERYL STEARATE • PENTYLENE GLYCOL • PEG-100 STEARATE • NIACINAMIDE • CETEARYL ALCOHOL • SODIUM HYDROXIDE • CAPRYLYL GLYCOL • CITRIC ACID • ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER
Formula code: B5144/7', 'REAL'),
('real-avene-hydrance-rich-40ml-20261206', 'Hydrance Rich Nemlendirici Krem 40 mL', 'Avène', 'moisturizer', 'complete', 'https://www.eau-thermale-avene.com.tr/p/hydrance-rich-nemlendirici-krem-3282779390132-89ed5d25', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA). MINERAL OIL (PARAFFINUM LIQUIDUM). GLYCERIN. ISOHEXADECANE. DIMETHICONE. CETEARYL ALCOHOL. CARTHAMUS TINCTORIUS (SAFFLOWER) SEED OIL (CARTHAMUS TINCTORIUS SEED OIL). ISOCETYL STEAROYL STEARATE. TRIETHYLHEXANOIN. GLYCERYL STEARATE. PEG-100 STEARATE. 1,2-HEXANEDIOL. BUTYROSPERMUM PARKII (SHEA) BUTTER (BUTYROSPERMUM PARKII BUTTER). CETEARYL GLUCOSIDE. BENZOIC ACID. FRAGRANCE (PARFUM). PHYTOSTEROLS. POLYACRYLATE-13. POLYISOBUTENE. POLYSORBATE 20. SODIUM HYDROXIDE. SORBITAN ISOSTEARATE. WATER (AQUA). XANTHAN GUM', 'REAL'),
('real-avene-tolerance-hydra10-cream-20261206', 'Tolérance Hydra-10 Nemlendirici Krem', 'Avène', 'moisturizer', 'complete', 'https://www.eau-thermale-avene.com.tr/p/tolerance-hydra-10-nemlendirici-krem-3282770388336-89ed5d25', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA). CAPRYLIC/CAPRIC TRIGLYCERIDE. GLYCERIN. BUTYROSPERMUM PARKII (SHEA) BUTTER (BUTYROSPERMUM PARKII BUTTER). CETEARYL ALCOHOL. CETEARYL GLUCOSIDE. CITRUS LIMON (LEMON) PEEL POWDER (CITRUS LIMON PEEL POWDER). DIUTAN GUM (SPHINGOMONAS FERMENT EXTRACT). SCLEROTIUM GUM. SODIUM HYALURONATE', 'REAL'),
('real-bioderma-hydrabio-cream-20261206', 'Hydrabio Cream', 'Bioderma', 'moisturizer', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/hydrabio/cream?page=1', '2026-12-06', 'AQUA/WATER/EAU, GLYCERIN, ISODODECANE, CYCLOPENTASILOXANE, PROPYLENE GLYCOL DICAPRYLATE/DICAPRATE, DIMETHICONE, PROPANEDIOL, XYLITOL, CETYL PALMITATE, HYDROGENATED POLYDECENE, NIACINAMIDE, TRIDECYL TRIMELLITATE, ARACHIDYL ALCOHOL, POLYMETHYLSILSESQUIOXANE, GLYCERYL DIBEHENATE, BEHENYL ALCOHOL, HDI/TRIMETHYLOL HEXYLLACTONE CROSSPOLYMER, TRIBEHENIN, DIMETHICONE/VINYL DIMETHICONE CROSSPOLYMER, PENTYLENE GLYCOL, TOCOPHERYL ACETATE, ARACHIDYL GLUCOSIDE, ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER, HYDROXYETHYL ACRYLATE/SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER, GLYCERYL BEHENATE, DISODIUM EDTA, SQUALANE, SALICYLIC ACID, SODIUM HYDROXIDE, MANNITOL, SODIUM HYALURONATE, HEXYLDECANOL, TOCOPHEROL, POLYSORBATE 60, RHAMNOSE, HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL, PYRUS MALUS (APPLE) SEED EXTRACT, BRASSICA CAMPESTRIS (RAPESEED) STEROLS, FRAGRANCE (PARFUM).
Formula code: BI 715', 'REAL'),
('real-bioderma-atoderm-cream-ultra-20261206', 'Atoderm Cream Ultra', 'Bioderma', 'moisturizer', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/atoderm/cream-ultra', '2026-12-06', 'AQUA/WATER/EAU, PARAFFINUM LIQUIDUM/MINERAL OIL/HUILE MINERALE, GLYCERIN, BRASSICA CAMPESTRIS (RAPESEED) SEED OIL, SODIUM POLYACRYLATE, PENTYLENE GLYCOL, CETEARYL ALCOHOL, 1,2 HEXANEDIOL, CAPRYLYL GLYCOL, ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER, SODIUM CITRATE, XYLITOL, CETEARYL GLUCOSIDE, MANNITOL, TOCOPHEROL, RHAMNOSE, XYLITYLGLUCOSIDE, HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL, ANHYDROXYLITOL, NIACINAMIDE, GLUCOSE, FRUCTOOLIGOSACCHARIDES, CAPRYLIC/CAPRIC TRIGLYCERIDE, LAMINARIA OCHROLEUCA EXTRACT.
Formula code: BI 475', 'REAL'),
('real-creamco-cloud-moisturizer-20261206', 'Cloud Moisturizer', 'Cream Co.', 'moisturizer', 'complete', 'https://creamco.com.tr/products/cloud-moisturizer', '2026-12-06', 'Aqua, Glycerin, Squalane, Propanediol, Xylitylglucoside, Saccharide Isomerate, Bisabolol, Propylene Glycol Dibenzoate, Isostearyl Alcohol, Pentylene Glycol, Caprylyl Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Anhydroxylitol, Sodium Acrylates Copolymer, Beta-Glucan, Calendula Officinalis Flower Oil, Xylitol, Lecithin, Sodium Hydroxide, Ethylhexylglycerin, Avena Sativa Kernel Extract, Citric Acid, Humulus Lupulus (Hops) Extract, Hydrolyzed Glycosaminoglycans, Ceramide 3, Sodium Hyaluronate, Sodium Citrate, Hydrolyzed Hyaluronic Acid, Hyaluronic Acid, Sodium Hyaluronate Crosspolymer, Terminalia Chebula Fruit Extract', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-cerave-lotion-20261206' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 3
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'CETEARYL ALCOHOL', 4
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'CETYL ALCOHOL', 5
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'DIMETHICONE', 6
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'PHENOXYETHANOL', 7
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'POLYSORBATE 20', 8
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'CETEARETH-20', 9
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'BEHENTRIMONIUM METHOSULFATE', 10
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'POLYGLYCERYL-3 DIISOSTEARATE', 11
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'SODIUM LAUROYL LACTYLATE', 12
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'ETHYLHEXYLGLYCERIN', 13
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'POTASSIUM PHOSPHATE', 14
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'DISODIUM EDTA', 15
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'DIPOTASSIUM PHOSPHATE', 16
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'CERAMIDE NP', 17
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'CERAMIDE AP', 18
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'PHYTOSPHINGOSINE', 19
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'CHOLESTEROL', 20
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'XANTHAN GUM', 21
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'CARBOMER', 22
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'SODIUM HYALURONATE', 23
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'TOCOPHEROL', 24
    UNION ALL SELECT 'real-cerave-lotion-20261206', 'CERAMIDE EOP', 25
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'ISOCETYL STEARATE', 2
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'COCO-CAPRYLATE/CAPRATE', 3
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'SQUALANE', 4
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'Butyrospermum Parkii (Shea) Butter', 5
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'GLYCERIN', 6
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'PROPANEDIOL', 7
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'CETYL ALCOHOL', 8
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'ALUMINUM STARCH OCTENYLSUCCINATE', 9
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'GLYCERYL STEARATE', 10
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'PENTYLENE GLYCOL', 11
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'PEG-100 STEARATE', 12
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'NIACINAMIDE', 13
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'CETEARYL ALCOHOL', 14
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'SODIUM HYDROXIDE', 15
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'CAPRYLYL GLYCOL', 16
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'CITRIC ACID', 17
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 18
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'Paraffinum Liquidum', 2
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'GLYCERIN', 3
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'ISOHEXADECANE', 4
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'DIMETHICONE', 5
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'CETEARYL ALCOHOL', 6
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'CARTHAMUS TINCTORIUS (SAFFLOWER) SEED OIL (CARTHAMUS TINCTORIUS SEED OIL)', 7
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'ISOCETYL STEAROYL STEARATE', 8
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'TRIETHYLHEXANOIN', 9
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'GLYCERYL STEARATE', 10
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'PEG-100 STEARATE', 11
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', '1,2-HEXANEDIOL', 12
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'Butyrospermum Parkii (Shea) Butter', 13
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'CETEARYL GLUCOSIDE', 14
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'BENZOIC ACID', 15
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'Parfum', 16
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'PHYTOSTEROLS', 17
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'POLYACRYLATE-13', 18
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'POLYISOBUTENE', 19
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'POLYSORBATE 20', 20
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'SODIUM HYDROXIDE', 21
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'SORBITAN ISOSTEARATE', 22
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'Aqua', 23
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'XANTHAN GUM', 24
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 2
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'GLYCERIN', 3
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'Butyrospermum Parkii (Shea) Butter', 4
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'CETEARYL ALCOHOL', 5
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'CETEARYL GLUCOSIDE', 6
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'CITRUS LIMON (LEMON) PEEL POWDER (CITRUS LIMON PEEL POWDER)', 7
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'DIUTAN GUM (SPHINGOMONAS FERMENT EXTRACT)', 8
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'SCLEROTIUM GUM', 9
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'SODIUM HYALURONATE', 10
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'ISODODECANE', 3
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'CYCLOPENTASILOXANE', 4
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'PROPYLENE GLYCOL DICAPRYLATE/DICAPRATE', 5
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'DIMETHICONE', 6
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'PROPANEDIOL', 7
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'XYLITOL', 8
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'CETYL PALMITATE', 9
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'HYDROGENATED POLYDECENE', 10
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'NIACINAMIDE', 11
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'TRIDECYL TRIMELLITATE', 12
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'ARACHIDYL ALCOHOL', 13
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'POLYMETHYLSILSESQUIOXANE', 14
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'GLYCERYL DIBEHENATE', 15
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'BEHENYL ALCOHOL', 16
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'HDI/TRIMETHYLOL HEXYLLACTONE CROSSPOLYMER', 17
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'TRIBEHENIN', 18
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'DIMETHICONE/VINYL DIMETHICONE CROSSPOLYMER', 19
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'PENTYLENE GLYCOL', 20
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'TOCOPHERYL ACETATE', 21
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'ARACHIDYL GLUCOSIDE', 22
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 23
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'HYDROXYETHYL ACRYLATE/SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER', 24
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'GLYCERYL BEHENATE', 25
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'DISODIUM EDTA', 26
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'SQUALANE', 27
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'SALICYLIC ACID', 28
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'SODIUM HYDROXIDE', 29
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'MANNITOL', 30
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'SODIUM HYALURONATE', 31
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'HEXYLDECANOL', 32
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'TOCOPHEROL', 33
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'POLYSORBATE 60', 34
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'RHAMNOSE', 35
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 36
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'PYRUS MALUS (APPLE) SEED EXTRACT', 37
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'BRASSICA CAMPESTRIS (RAPESEED) STEROLS', 38
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'Parfum', 39
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'Paraffinum Liquidum', 2
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'GLYCERIN', 3
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'BRASSICA CAMPESTRIS (RAPESEED) SEED OIL', 4
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'SODIUM POLYACRYLATE', 5
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'PENTYLENE GLYCOL', 6
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'CETEARYL ALCOHOL', 7
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', '1,2-Hexanediol', 8
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'CAPRYLYL GLYCOL', 9
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 10
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'SODIUM CITRATE', 11
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'XYLITOL', 12
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'CETEARYL GLUCOSIDE', 13
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'MANNITOL', 14
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'TOCOPHEROL', 15
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'RHAMNOSE', 16
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'XYLITYLGLUCOSIDE', 17
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 18
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'ANHYDROXYLITOL', 19
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'NIACINAMIDE', 20
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'GLUCOSE', 21
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'FRUCTOOLIGOSACCHARIDES', 22
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 23
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'LAMINARIA OCHROLEUCA EXTRACT', 24
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Glycerin', 2
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Squalane', 3
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Propanediol', 4
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Xylitylglucoside', 5
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Saccharide Isomerate', 6
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Bisabolol', 7
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Propylene Glycol Dibenzoate', 8
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Isostearyl Alcohol', 9
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Pentylene Glycol', 10
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Caprylyl Glycol', 11
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Acrylates/C10-30 Alkyl Acrylate Crosspolymer', 12
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Anhydroxylitol', 13
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Sodium Acrylates Copolymer', 14
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Beta-Glucan', 15
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Calendula Officinalis Flower Oil', 16
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Xylitol', 17
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Lecithin', 18
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Sodium Hydroxide', 19
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Ethylhexylglycerin', 20
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Avena Sativa Kernel Extract', 21
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Citric Acid', 22
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Humulus Lupulus (Hops) Extract', 23
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Hydrolyzed Glycosaminoglycans', 24
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Ceramide 3', 25
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Sodium Hyaluronate', 26
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Sodium Citrate', 27
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Hydrolyzed Hyaluronic Acid', 28
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Hyaluronic Acid', 29
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Sodium Hyaluronate Crosspolymer', 30
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'Terminalia Chebula Fruit Extract', 31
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
    SELECT 'real-cerave-lotion-20261206' AS catalogue_key, 'dry' AS skin_type, 'Üretici: kuru ve çok kuru ciltler; yüz ve vücut kullanımı.' AS statement
    UNION ALL SELECT 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'dry', 'Üretici: kuru ve hassas ciltler.'
    UNION ALL SELECT 'real-avene-hydrance-rich-40ml-20261206', 'dry', 'Üretici: kuru, çok kuru ve hassas ciltler.'
    UNION ALL SELECT 'real-avene-tolerance-hydra10-cream-20261206', 'dry', 'Üretici: kuru veya çok kuru hassas ciltler.'
    UNION ALL SELECT 'real-bioderma-hydrabio-cream-20261206', 'dry', 'Üretici: kurudan çok kuruya dönük nemsiz ve hassas ciltler.'
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'dry', 'Üretici: normal ve kuru ciltler; yüz ve vücut kullanımı.'
    UNION ALL SELECT 'real-bioderma-atoderm-cream-ultra-20261206', 'normal', 'Üretici: normal ve kuru ciltler; yüz ve vücut kullanımı.'
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'dry', 'Üretici: hassas ciltler başta olmak üzere tüm cilt tipleri.'
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'normal', 'Üretici: hassas ciltler başta olmak üzere tüm cilt tipleri.'
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'combination', 'Üretici: hassas ciltler başta olmak üzere tüm cilt tipleri.'
    UNION ALL SELECT 'real-creamco-cloud-moisturizer-20261206', 'oily', 'Üretici: hassas ciltler başta olmak üzere tüm cilt tipleri.'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-cerave-lotion-20261206', 'real-lrp-toleriane-sensitive-riche-40ml-20261206', 'real-avene-hydrance-rich-40ml-20261206', 'real-avene-tolerance-hydra10-cream-20261206', 'real-bioderma-hydrabio-cream-20261206', 'real-bioderma-atoderm-cream-ultra-20261206', 'real-creamco-cloud-moisturizer-20261206')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
