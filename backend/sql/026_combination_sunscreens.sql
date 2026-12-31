-- 3 REAL ürün, 2026-12-06 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: combination_sunscreens_2026-12-06.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('ZINC OXIDE [NANO]', 'REAL'),
('DIMETHICONE', 'REAL'),
('ISODODECANE', 'REAL'),
('ISOSTEARYL ISOSTEARATE', 'REAL'),
('BUTYROSPERMUM PARKII (SHEA) OIL', 'REAL'),
('TITANIUM DIOXIDE [NANO]', 'REAL'),
('PROPYLHEPTYL CAPRYLATE', 'REAL'),
('DIPROPYLENE GLYCOL', 'REAL'),
('METHYL METHACRYLATE CROSSPOLYMER', 'REAL'),
('SILICA', 'REAL'),
('POLYMETHYLSILSESQUIOXANE', 'REAL'),
('Aqua', 'REAL'),
('POLYHYDROXYSTEARIC ACID', 'REAL'),
('HDI/TRIMETHYLOL HEXYLLACTONE CROSSPOLYMER', 'REAL'),
('IRON OXIDES (CI 77492)', 'REAL'),
('PEG-10 DIMETHICONE', 'REAL'),
('POLYSILICONE-11', 'REAL'),
('TRIETHOXYCAPRYLYLSILANE', 'REAL'),
('SALICYLIC ACID', 'REAL'),
('BUTYLENE GLYCOL', 'REAL'),
('IRON OXIDES (CI 77491)', 'REAL'),
('CAPRYLOYL GLYCINE', 'REAL'),
('PROPYL GALLATE', 'REAL'),
('IRON OXIDES (CI 77499)', 'REAL'),
('HYDROGENATED LECITHIN', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL'),
('DECYL GLUCOSIDE', 'REAL'),
('TOCOPHEROL', 'REAL'),
('ECTOIN', 'REAL'),
('MANNITOL', 'REAL'),
('XYLITOL', 'REAL'),
('ALUMINA', 'REAL'),
('MAGNESIUM OXIDE', 'REAL'),
('C12-15 Alkyl Benzoate', 'REAL'),
('Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 'REAL'),
('Diethylamino Hydroxybenzoyl Hexyl Benzoate', 'REAL'),
('Ethylhexyl Salicylate', 'REAL'),
('Dimethicone', 'REAL'),
('Ethylhexyl Triazone', 'REAL'),
('Caprylic/Capric Triglyceride', 'REAL'),
('C13-15 Alkane', 'REAL'),
('Coco-Caprylate/Caprate', 'REAL'),
('Dipropylene Glycol', 'REAL'),
('Ceteareth-20', 'REAL'),
('Caprylyl Methicone', 'REAL'),
('Cetearyl Olivate', 'REAL'),
('Polysorbate-20', 'REAL'),
('Titanium Dioxide', 'REAL'),
('Sorbitan Olivate', 'REAL'),
('Ethylhexyl Palmitate', 'REAL'),
('Phenoxyethanol', 'REAL'),
('Cetearyl Alcohol', 'REAL'),
('Isopropyl Myristate', 'REAL'),
('Niacinamide', 'REAL'),
('Centella Asiatica Leaf Extract', 'REAL'),
('Panthenol', 'REAL'),
('Dimethicone/Vinyldimethicone Crosspolymer', 'REAL'),
('Xanthan Gum', 'REAL'),
('Palmitic Acid', 'REAL'),
('Stearic Acid', 'REAL'),
('Ethylhexylglycerin', 'REAL'),
('Tocopheryl Acetate', 'REAL'),
('Glycerin', 'REAL'),
('Propylene Glycol', 'REAL'),
('Myristic Acid', 'REAL'),
('Sodium Acrylates Copolymer', 'REAL'),
('Silica', 'REAL'),
('PEG-7 Glyceryl Cocoate', 'REAL'),
('Sodium Lauroyl Lactylate', 'REAL'),
('Butylene Glycol', 'REAL'),
('Ceramide NP', 'REAL'),
('Ceramide AP', 'REAL'),
('Phytosphingosine', 'REAL'),
('Cholesterol', 'REAL'),
('Carbomer', 'REAL'),
('Ceramide EOP', 'REAL'),
('Palmitoyl Tripeptide-1', 'REAL'),
('Palmitoyl Tetrapeptide-7', 'REAL'),
('Lecithin', 'REAL'),
('1,2-Hexanediol', 'REAL'),
('Caprylyl Glycol', 'REAL'),
('Glucose', 'REAL'),
('Sodium Hyaluronate', 'REAL'),
('Chondrus Crispus Extract', 'REAL'),
('Hydroxypropyltrimonium Hyaluronate', 'REAL'),
('Hydrolyzed Hyaluronic Acid', 'REAL'),
('Sodium Acetylated Hyaluronate', 'REAL'),
('Hyaluronic Acid', 'REAL'),
('Sodium Hyaluronate Crosspolymer', 'REAL'),
('Hydrolyzed Sodium Hyaluronate', 'REAL'),
('Potassium Hyaluronate', 'REAL'),
('Potassium Sorbate', 'REAL'),
('Triethoxycaprylylsilane', 'REAL'),
('CI 77492', 'REAL'),
('CI 77491', 'REAL'),
('AVENE THERMAL SPRING WATER (AVENE AQUA)', 'REAL'),
('C12-15 ALKYL BENZOATE', 'REAL'),
('DICAPRYLYL CARBONATE', 'REAL'),
('DIISOPROPYL ADIPATE', 'REAL'),
('GLYCERIN', 'REAL'),
('METHYLENE BIS-BENZOTRIAZOLYL TETRAMETHYLBUTYLPHENOL [NANO]', 'REAL'),
('BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 'REAL'),
('DIETHYLHEXYL BUTAMIDO TRIAZONE', 'REAL'),
('ALUMINUM STARCH OCTENYLSUCCINATE', 'REAL'),
('BUTYL METHOXYDIBENZOYLMETHANE', 'REAL'),
('METHYL GLUCETH-20', 'REAL'),
('POLYMETHYL METHACRYLATE', 'REAL'),
('ISOCETYL STEAROYL STEARATE', 'REAL'),
('TRIETHYLHEXANOIN', 'REAL'),
('HYDROGENATED STARCH HYDROLYSATE', 'REAL'),
('GLYCERYL STEARATE', 'REAL'),
('PEG-100 STEARATE', 'REAL'),
('POTASSIUM CETYL PHOSPHATE', 'REAL'),
('BENZOIC ACID', 'REAL'),
('CAPRYLIC/CAPRIC TRIGLYCERIDE', 'REAL'),
('DISODIUM EDTA', 'REAL'),
('Parfum', 'REAL'),
('GLYCERYL BEHENATE', 'REAL'),
('GLYCERYL DIBEHENATE', 'REAL'),
('PHYTOSTEROLS', 'REAL'),
('POLYACRYLATE-13', 'REAL'),
('POLYISOBUTENE', 'REAL'),
('POLYSORBATE 20', 'REAL'),
('PROPYLENE GLYCOL', 'REAL'),
('SORBITAN ISOSTEARATE', 'REAL'),
('TOCOPHERYL GLUCOSIDE', 'REAL'),
('TRIBEHENIN', 'REAL'),
('XANTHAN GUM', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-bioderma-nude-light-spf50-20261206', 'Photoderm NUDE Touch SPF50+ Light', 'Bioderma', 'sunscreen', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/photoderm/nude-touch-spf50-light', '2026-12-06', 'ZINC OXIDE [NANO], DIMETHICONE, ISODODECANE, ISOSTEARYL ISOSTEARATE, BUTYROSPERMUM PARKII (SHEA) OIL, TITANIUM DIOXIDE [NANO], PROPYLHEPTYL CAPRYLATE, DIPROPYLENE GLYCOL, METHYL METHACRYLATE CROSSPOLYMER, SILICA, POLYMETHYLSILSESQUIOXANE, AQUA/WATER/EAU, POLYHYDROXYSTEARIC ACID, HDI/ TRIMETHYLOL HEXYLLACTONE CROSSPOLYMER, IRON OXIDES (CI 77492), PEG-10 DIMETHICONE, POLYSILICONE-11, TRIETHOXYCAPRYLYLSILANE, SALICYLIC ACID, BUTYLENE GLYCOL, IRON OXIDES (CI 77491), CAPRYLOYL GLYCINE, PROPYL GALLATE, IRON OXIDES (CI 77499), HYDROGENATED LECITHIN, CAPRYLYL GLYCOL, DECYL GLUCOSIDE, TOCOPHEROL, ECTOIN, MANNITOL, XYLITOL, ALUMINA, MAGNESIUM OXIDE
Formula code: BI 739
Source note: Light renk tonu. Kaynaktaki HDI/ sonrası boşluk sözlük adında kaldırıldı; ham liste korundu.', 'REAL'),
('real-creamco-everyday-pink-spf50-20261206', 'Everyday Pink SPF50 PA++++ — Pembe Renkli', 'Cream Co.', 'sunscreen', 'complete', 'https://creamco.com.tr/products/everyday-pink-spf', '2026-12-06', 'Aqua, C12-15 Alkyl Benzoate, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Diethylamino Hydroxybenzoyl Hexyl Benzoate, Ethylhexyl Salicylate, Dimethicone, Ethylhexyl Triazone, Caprylic/Capric Triglyceride, C13-15 Alkane, Coco-Caprylate/Caprate, Dipropylene Glycol, Ceteareth-20, Caprylyl Methicone, Cetearyl Olivate, Polysorbate-20, Titanium Dioxide, Sorbitan Olivate, Ethylhexyl Palmitate, Phenoxyethanol, Cetearyl Alcohol, Isopropyl Myristate, Niacinamide, Centella Asiatica Leaf Extract, Panthenol, Dimethicone/Vinyldimethicone Crosspolymer , Xanthan Gum, Palmitic Acid, Stearic Acid, Ethylhexylglycerin, Tocopheryl Acetate, Gliserin, Propylene Glycol, Myristic Acid, Sodium Acrylates Copolymer, Silica, PEG-7 Glyceryl Cocoate, Sodium Lauroyl Lactylate, Butylene Glycol, Ceramide NP, Ceramide AP, Phytosphingosine, Cholesterol, Carbomer, Ceramide EOP, Palmitoyl Tripeptide-1, Palmitoyl Tetrapeptide-7, Lecithin, 1,2-Hexanediol, Caprylyl Glycol, Glucose, Sodium Hyaluronate, Chondrus Crispus Extract, Hydroxypropyltrimonium Hyaluronate, Hydrolyzed Hyaluronic Acid,  Sodium Acetylated Hyaluronate, Hyaluronic Acid, Sodium Hyaluronate Crosspolymer, Hydrolyzed Sodium Hyaluronate, Potassium Hyaluronate, Potassium Sorbate, Triethoxycaprylylsilane, CI 77492 , CI 77491
Source note: Pembe renkli sürüm. Kaynaktaki Gliserin sözlükte Glycerin olarak eşlendi; ham liste korundu.', 'REAL'),
('real-avene-hydrance-uv-light-spf30-20261206', 'Hydrance UV Light SPF30 Nemlendirici Emülsiyon 40 mL', 'Avène', 'sunscreen', 'complete', 'https://www.eau-thermale-avene.com.tr/p/hydrance-uv-light-nemlendirici-emuelsiyon-3282770208788-89ed5d25', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA). C12-15 ALKYL BENZOATE. DICAPRYLYL CARBONATE. DIISOPROPYL ADIPATE. GLYCERIN. METHYLENE BIS-BENZOTRIAZOLYL TETRAMETHYLBUTYLPHENOL [NANO]. WATER (AQUA). BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE. DIETHYLHEXYL BUTAMIDO TRIAZONE. ALUMINUM STARCH OCTENYLSUCCINATE. BUTYL METHOXYDIBENZOYLMETHANE. METHYL GLUCETH-20. POLYMETHYL METHACRYLATE. ISOCETYL STEAROYL STEARATE. TRIETHYLHEXANOIN. HYDROGENATED STARCH HYDROLYSATE. GLYCERYL STEARATE. PEG-100 STEARATE. POTASSIUM CETYL PHOSPHATE. BENZOIC ACID. CAPRYLIC/CAPRIC TRIGLYCERIDE. CAPRYLYL GLYCOL. DECYL GLUCOSIDE. DISODIUM EDTA. FRAGRANCE (PARFUM). GLYCERYL BEHENATE. GLYCERYL DIBEHENATE. PHYTOSTEROLS. POLYACRYLATE-13. POLYISOBUTENE. POLYSORBATE 20. PROPYLENE GLYCOL. SORBITAN ISOSTEARATE. TOCOPHEROL. TOCOPHERYL GLUCOSIDE. TRIBEHENIN. XANTHAN GUM
Source note: SPF30 içeren nemlendirici; güneş koruyucu kategorisinde tutulur. SPF içermeyen Hydrance Light ile ayrı üründür.', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-bioderma-nude-light-spf50-20261206' AS product_key, 'ZINC OXIDE [NANO]' AS inci, 1 AS pos
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'DIMETHICONE', 2
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'ISODODECANE', 3
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'ISOSTEARYL ISOSTEARATE', 4
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'BUTYROSPERMUM PARKII (SHEA) OIL', 5
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'TITANIUM DIOXIDE [NANO]', 6
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'PROPYLHEPTYL CAPRYLATE', 7
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'DIPROPYLENE GLYCOL', 8
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'METHYL METHACRYLATE CROSSPOLYMER', 9
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'SILICA', 10
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'POLYMETHYLSILSESQUIOXANE', 11
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'Aqua', 12
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'POLYHYDROXYSTEARIC ACID', 13
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'HDI/TRIMETHYLOL HEXYLLACTONE CROSSPOLYMER', 14
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'IRON OXIDES (CI 77492)', 15
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'PEG-10 DIMETHICONE', 16
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'POLYSILICONE-11', 17
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'TRIETHOXYCAPRYLYLSILANE', 18
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'SALICYLIC ACID', 19
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'BUTYLENE GLYCOL', 20
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'IRON OXIDES (CI 77491)', 21
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'CAPRYLOYL GLYCINE', 22
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'PROPYL GALLATE', 23
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'IRON OXIDES (CI 77499)', 24
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'HYDROGENATED LECITHIN', 25
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'CAPRYLYL GLYCOL', 26
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'DECYL GLUCOSIDE', 27
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'TOCOPHEROL', 28
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'ECTOIN', 29
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'MANNITOL', 30
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'XYLITOL', 31
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'ALUMINA', 32
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'MAGNESIUM OXIDE', 33
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'C12-15 Alkyl Benzoate', 2
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 3
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Diethylamino Hydroxybenzoyl Hexyl Benzoate', 4
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Ethylhexyl Salicylate', 5
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Dimethicone', 6
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Ethylhexyl Triazone', 7
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Caprylic/Capric Triglyceride', 8
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'C13-15 Alkane', 9
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Coco-Caprylate/Caprate', 10
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Dipropylene Glycol', 11
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Ceteareth-20', 12
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Caprylyl Methicone', 13
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Cetearyl Olivate', 14
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Polysorbate-20', 15
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Titanium Dioxide', 16
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Sorbitan Olivate', 17
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Ethylhexyl Palmitate', 18
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Phenoxyethanol', 19
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Cetearyl Alcohol', 20
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Isopropyl Myristate', 21
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Niacinamide', 22
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Centella Asiatica Leaf Extract', 23
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Panthenol', 24
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Dimethicone/Vinyldimethicone Crosspolymer', 25
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Xanthan Gum', 26
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Palmitic Acid', 27
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Stearic Acid', 28
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Ethylhexylglycerin', 29
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Tocopheryl Acetate', 30
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Glycerin', 31
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Propylene Glycol', 32
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Myristic Acid', 33
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Sodium Acrylates Copolymer', 34
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Silica', 35
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'PEG-7 Glyceryl Cocoate', 36
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Sodium Lauroyl Lactylate', 37
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Butylene Glycol', 38
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Ceramide NP', 39
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Ceramide AP', 40
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Phytosphingosine', 41
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Cholesterol', 42
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Carbomer', 43
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Ceramide EOP', 44
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Palmitoyl Tripeptide-1', 45
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Palmitoyl Tetrapeptide-7', 46
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Lecithin', 47
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', '1,2-Hexanediol', 48
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Caprylyl Glycol', 49
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Glucose', 50
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Sodium Hyaluronate', 51
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Chondrus Crispus Extract', 52
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Hydroxypropyltrimonium Hyaluronate', 53
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Hydrolyzed Hyaluronic Acid', 54
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Sodium Acetylated Hyaluronate', 55
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Hyaluronic Acid', 56
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Sodium Hyaluronate Crosspolymer', 57
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Hydrolyzed Sodium Hyaluronate', 58
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Potassium Hyaluronate', 59
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Potassium Sorbate', 60
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'Triethoxycaprylylsilane', 61
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'CI 77492', 62
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'CI 77491', 63
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'C12-15 ALKYL BENZOATE', 2
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'DICAPRYLYL CARBONATE', 3
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'DIISOPROPYL ADIPATE', 4
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'GLYCERIN', 5
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'METHYLENE BIS-BENZOTRIAZOLYL TETRAMETHYLBUTYLPHENOL [NANO]', 6
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'Aqua', 7
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 8
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'DIETHYLHEXYL BUTAMIDO TRIAZONE', 9
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'ALUMINUM STARCH OCTENYLSUCCINATE', 10
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'BUTYL METHOXYDIBENZOYLMETHANE', 11
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'METHYL GLUCETH-20', 12
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'POLYMETHYL METHACRYLATE', 13
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'ISOCETYL STEAROYL STEARATE', 14
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'TRIETHYLHEXANOIN', 15
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'HYDROGENATED STARCH HYDROLYSATE', 16
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'GLYCERYL STEARATE', 17
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'PEG-100 STEARATE', 18
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'POTASSIUM CETYL PHOSPHATE', 19
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'BENZOIC ACID', 20
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 21
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'CAPRYLYL GLYCOL', 22
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'DECYL GLUCOSIDE', 23
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'DISODIUM EDTA', 24
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'Parfum', 25
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'GLYCERYL BEHENATE', 26
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'GLYCERYL DIBEHENATE', 27
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'PHYTOSTEROLS', 28
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'POLYACRYLATE-13', 29
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'POLYISOBUTENE', 30
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'POLYSORBATE 20', 31
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'PROPYLENE GLYCOL', 32
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'SORBITAN ISOSTEARATE', 33
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'TOCOPHEROL', 34
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'TOCOPHERYL GLUCOSIDE', 35
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'TRIBEHENIN', 36
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'XANTHAN GUM', 37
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
    SELECT 'real-bioderma-nude-light-spf50-20261206' AS catalogue_key, 'combination' AS skin_type, 'Üretici: karma, yağlı ve akne eğilimli ciltler.' AS statement
    UNION ALL SELECT 'real-bioderma-nude-light-spf50-20261206', 'oily', 'Üretici: karma, yağlı ve akne eğilimli ciltler.'
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'dry', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'normal', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'combination', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-creamco-everyday-pink-spf50-20261206', 'oily', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'normal', 'Üretici: normal, karma ve hassas ciltler.'
    UNION ALL SELECT 'real-avene-hydrance-uv-light-spf30-20261206', 'combination', 'Üretici: normal, karma ve hassas ciltler.'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-bioderma-nude-light-spf50-20261206', 'real-creamco-everyday-pink-spf50-20261206', 'real-avene-hydrance-uv-light-spf30-20261206')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
