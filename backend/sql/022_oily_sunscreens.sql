-- 5 REAL ürün, 2026-12-06 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: oily_sunscreens_2026-12-06.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('ALCOHOL DENAT.', 'REAL'),
('TRIETHYL CITRATE', 'REAL'),
('DIISOPROPYL SEBACATE', 'REAL'),
('SILICA', 'REAL'),
('BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 'REAL'),
('ETHYLHEXYL SALICYLATE', 'REAL'),
('ETHYLHEXYL TRIAZONE', 'REAL'),
('BUTYL METHOXYDIBENZOYLMETHANE', 'REAL'),
('GLYCERIN', 'REAL'),
('PROPANEDIOL', 'REAL'),
('C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER', 'REAL'),
('C12-15 ALKYL BENZOATE', 'REAL'),
('SODIUM CITRATE', 'REAL'),
('METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE', 'REAL'),
('PERLITE', 'REAL'),
('TOCOPHEROL', 'REAL'),
('CAPRYLIC/CAPRIC TRIGLYCERIDE', 'REAL'),
('ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 'REAL'),
('BIXA ORELLANA SEED EXTRACT', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL'),
('CITRIC ACID', 'REAL'),
('DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 'REAL'),
('DROMETRIZOLE TRISILOXANE', 'REAL'),
('HYDROXYACETOPHENONE', 'REAL'),
('HYDROXYETHYLCELLULOSE', 'REAL'),
('MALTODEXTRIN', 'REAL'),
('PENTYLENE GLYCOL', 'REAL'),
('SILICA SILYLATE', 'REAL'),
('TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID', 'REAL'),
('TRIETHANOLAMINE', 'REAL'),
('TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 'REAL'),
('ZINC PCA', 'REAL'),
('Parfum', 'REAL'),
('DIISOPROPYL ADIPATE', 'REAL'),
('PEG-8', 'REAL'),
('DIPROPYLENE GLYCOL', 'REAL'),
('ALUMINUM STARCH OCTENYLSUCCINATE', 'REAL'),
('ACRYLATES COPOLYMER', 'REAL'),
('PENTAERYTHRITYL TETRA-DI-T-BUTYL HYDROXYHYDROCINNAMATE', 'REAL'),
('SODIUM POLYACRYLATE', 'REAL'),
('METHYLENE BIS-BENZOTRIAZOLYL TETRAMETHYLBUTYLPHENOL [NANO]', 'REAL'),
('CORN STARCH MODIFIED', 'REAL'),
('POTASSIUM CETYL PHOSPHATE', 'REAL'),
('BRASSICA CAMPESTRIS/ALEURITES FORDII OIL COPOLYMER', 'REAL'),
('HYDROXYETHYL ACRYLATE/ SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER', 'REAL'),
('1,2-HEXANEDIOL', 'REAL'),
('DECYL GLUCOSIDE', 'REAL'),
('GLYCOLIC ACID', 'REAL'),
('BORON NITRIDE', 'REAL'),
('SALICYLIC ACID', 'REAL'),
('TOCOPHERYL ACETATE', 'REAL'),
('PROPYLENE GLYCOL', 'REAL'),
('XANTHAN GUM', 'REAL'),
('SODIUM HYDROXIDE', 'REAL'),
('POLYSORBATE 60', 'REAL'),
('SORBITAN ISOSTEARATE', 'REAL'),
('ECTOIN', 'REAL'),
('MANNITOL', 'REAL'),
('XYLITOL', 'REAL'),
('RHAMNOSE', 'REAL'),
('GINKGO BILOBA LEAF EXTRACT', 'REAL'),
('FRUCTOOLIGOSACCHARIDES', 'REAL'),
('PROPYL GALLATE', 'REAL'),
('LAMINARIA OCHROLEUCA EXTRACT', 'REAL'),
('AVENE THERMAL SPRING WATER (AVENE AQUA)', 'REAL'),
('ORYZA SATIVA (RICE) STARCH (ORYZA SATIVA STARCH)', 'REAL'),
('PHENYLENE BIS-DIPHENYLTRIAZINE', 'REAL'),
('GLYCERYL LAURATE', 'REAL'),
('GLYCERYL STEARATE', 'REAL'),
('STEARYL ALCOHOL', 'REAL'),
('TAPIOCA STARCH', 'REAL'),
('VP/EICOSENE COPOLYMER', 'REAL'),
('BENZOIC ACID', 'REAL'),
('GLYCERYL BEHENATE', 'REAL'),
('GLYCERYL DIBEHENATE', 'REAL'),
('PPG-1-PEG-9 LAURYL GLYCOL ETHER', 'REAL'),
('RED 33 (CI 17200)', 'REAL'),
('TERPINEOL', 'REAL'),
('TOCOPHERYL GLUCOSIDE', 'REAL'),
('TRIBEHENIN', 'REAL'),
('VANILLIN', 'REAL'),
('ZINC GLUCONATE', 'REAL'),
('Alcohol Denat.', 'REAL'),
('C12-15 Alkyl Benzoate', 'REAL'),
('Ethylhexyl Triazone', 'REAL'),
('Dibutyl Adipate', 'REAL'),
('Diethylamino Hydroxybenzoyl Hexyl Benzoate', 'REAL'),
('Phenylbenzimidazole Sulfonic Acid', 'REAL'),
('Tapioca Starch', 'REAL'),
('Polyglyceryl-6 Stearate', 'REAL'),
('Distarch Phosphate', 'REAL'),
('Silica Dimethyl Silylate', 'REAL'),
('Glycerin', 'REAL'),
('Niacinamide', 'REAL'),
('Carnitine', 'REAL'),
('Glycyrrhiza Inflata Root Extract', 'REAL'),
('Tocopheryl Acetate', 'REAL'),
('Polyglyceryl-6 Behenate', 'REAL'),
('Glyceryl Stearate', 'REAL'),
('Cetearyl Alcohol', 'REAL'),
('Copernicia Cerifera Cera', 'REAL'),
('Hydroxyacetophenone', 'REAL'),
('Decylene Glycol', 'REAL'),
('Hydroxypropyl Methylcellulose', 'REAL'),
('Hydroxypropyl Starch Phosphate', 'REAL'),
('Xanthan Gum', 'REAL'),
('Oryza Sativa Starch', 'REAL'),
('Trisodium Ethylenediamine Disuccinate', 'REAL'),
('Sodium Hydro xide', 'REAL'),
('Phenoxyethanol', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-lrp-uvmune-oil-fluid-50ml-20261206', 'Anthelios UVMune 400 Oil Control Fluid SPF50+ 50 mL', 'La Roche-Posay', 'sunscreen', 'complete', 'https://www.laroche-posay.com.tr/anthelios-uvmune-400-oil-control-fluid-spf50-plus', '2026-12-06', 'AQUA / WATER / EAU • ALCOHOL DENAT. • TRIETHYL CITRATE • DIISOPROPYL SEBACATE • SILICA • BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE • ETHYLHEXYL SALICYLATE • ETHYLHEXYL TRIAZONE • BUTYL METHOXYDIBENZOYLMETHANE • GLYCERIN • PROPANEDIOL • C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER • C12-15 ALKYL BENZOATE • SODIUM CITRATE • METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE • PERLITE • TOCOPHEROL • CAPRYLIC/CAPRIC TRIGLYCERIDE • ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER • BIXA ORELLANA SEED EXTRACT • CAPRYLYL GLYCOL • CITRIC ACID • DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE • DROMETRIZOLE TRISILOXANE • HYDROXYACETOPHENONE • HYDROXYETHYLCELLULOSE • MALTODEXTRIN • PENTYLENE GLYCOL • SILICA SILYLATE • TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID • TRIETHANOLAMINE • TRISODIUM ETHYLENEDIAMINE DISUCCINATE • ZINC PCA • PARFUM / FRAGRANCE
Source note: Daha önce kaydedilen Invisible Fluid sürümüyle ayrı ürün/formül olarak tutulur.', 'REAL'),
('real-lrp-uvmune-oil-gel-50ml-20261206', 'Anthelios UVMune 400 Oil Control Gel-Cream SPF50+ 50 mL', 'La Roche-Posay', 'sunscreen', 'complete', 'https://www.laroche-posay.com.tr/anthelios-dry-touch-spf50-gunes-koruyucu', '2026-12-06', 'AQUA / WATER ● DIISOPROPYL SEBACATE ● SILICA ● ALCOHOL DENAT. ● ETHYLHEXYL SALICYLATE ● ETHYLHEXYL TRIAZONE ● BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE ● DIISOPROPYL ADIPATE ● PEG-8 ● DIPROPYLENE GLYCOL ● C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER ● GLYCERIN ● DROMETRIZOLE TRISILOXANE ● ALUMINUM STARCH OCTENYLSUCCINATE ● BUTYL METHOXYDIBENZOYLMETHANE ● METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE ● TOCOPHEROL ● DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE ● ACRYLATES COPOLYMER ● ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER ● BIXA ORELLANA SEED EXTRACT ● CAPRYLYL GLYCOL ● CITRIC ACID ● HYDROXYACETOPHENONE ● MALTODEXTRIN ● PENTAERYTHRITYL TETRA-DI-T-BUTYL HYDROXYHYDROCINNAMATE ● PENTYLENE GLYCOL ● SILICA SILYLATE ● SODIUM POLYACRYLATE ● TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID ● TRIETHANOLAMINE ● TRISODIUM ETHYLENEDIAMINE DISUCCINATE ● ZINC PCA
Source note: Sayfa adresi eski Dry Touch adını içerir; kayıt, sayfada gösterilen UVMune 400 Oil Control Gel-Cream ürününün içeriklerini tutar.', 'REAL'),
('real-bioderma-akn-mat-spf30-20261206', 'Photoderm AKN Mat SPF30', 'Bioderma', 'sunscreen', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/photoderm/akn-mat-spf30', '2026-12-06', 'AQUA/WATER/EAU, C12-15 ALKYL BENZOATE, METHYLENE BIS-BENZOTRIAZOLYL TETRAMETHYLBUTYLPHENOL [NANO], CORN STARCH MODIFIED, DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE, ETHYLHEXYL TRIAZONE, POTASSIUM CETYL PHOSPHATE, BRASSICA CAMPESTRIS/ALEURITES FORDII OIL COPOLYMER, HYDROXYETHYL ACRYLATE/ SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER, 1,2-HEXANEDIOL, BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE, SILICA, DECYL GLUCOSIDE, GLYCOLIC ACID, BORON NITRIDE, SALICYLIC ACID, TOCOPHERYL ACETATE, PROPYLENE GLYCOL, XANTHAN GUM, SODIUM HYDROXIDE, POLYSORBATE 60, SORBITAN ISOSTEARATE, ECTOIN, MANNITOL, XYLITOL, RHAMNOSE, GINKGO BILOBA LEAF EXTRACT, FRUCTOOLIGOSACCHARIDES, PROPYL GALLATE, CAPRYLIC/CAPRIC TRIGLYCERIDE, TOCOPHEROL, LAMINARIA OCHROLEUCA EXTRACT, FRAGRANCE (PARFUM).
Formula code: BI 573', 'REAL'),
('real-avene-cleanance-spf50-50ml-20261206', 'Cleanance SPF50+ Güneş Kremi 50 mL', 'Avène', 'sunscreen', 'complete', 'https://www.eau-thermale-avene.com.tr/p/cleanance-spf50-3282770149548-89ed5d25', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA). C12-15 ALKYL BENZOATE. DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE. ETHYLHEXYL TRIAZONE. ORYZA SATIVA (RICE) STARCH (ORYZA SATIVA STARCH). WATER (AQUA). PHENYLENE BIS-DIPHENYLTRIAZINE. GLYCERIN. BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE. POTASSIUM CETYL PHOSPHATE. GLYCERYL LAURATE. GLYCERYL STEARATE. STEARYL ALCOHOL. TAPIOCA STARCH. VP/EICOSENE COPOLYMER. BENZOIC ACID. CAPRYLIC/CAPRIC TRIGLYCERIDE. CAPRYLYL GLYCOL. FRAGRANCE (PARFUM). GLYCERYL BEHENATE. GLYCERYL DIBEHENATE. PPG-1-PEG-9 LAURYL GLYCOL ETHER. RED 33 (CI 17200). TERPINEOL. TOCOPHERYL GLUCOSIDE. TRIBEHENIN. VANILLIN. XANTHAN GUM. ZINC GLUCONATE', 'REAL'),
('real-nivea-derma-uv-spf50-40ml-20261206', 'Derma Skin Clear Günlük UV Fluid SPF50+ 40 mL', 'Nivea', 'sunscreen', 'complete', 'https://www.nivea.com.tr/urunler/derma-skin-clear-guenluek-uv-fluid-krem-40060001746860082.html', '2026-12-06', 'Aqua, Alcohol Denat., C12-15 Alkyl Benzoate, Ethylhexyl Triazone, Dibutyl Adipate, Diethylamino Hydro xybenzoyl Hexyl Benzoate, Phenylbenzimidazole Sulfonic Acid, Tapioca Starch, Polyglyceryl-6 Stearate, Distarch Phosphate, Silica Dimethyl Silylate, Glycerin, Niacinamide, Carnitine, Glycyrrhiza Inflata Root Extract, Tocopheryl Acetate, Polyglyceryl-6 Behenate, Glyceryl Stearate, Cetearyl Alcohol, Copernicia Cerifera Cera, Hydro xyacetophenone, Decylene Glycol, Hydro xypropyl Methylcellulose, Hydro xypropyl Starch Phosphate, Xanthan Gum, Oryza Sativa Starch, Trisodium Ethylenediamine Disuccinate, Sodium Hydro xide, Phenoxyethanol, Parfum
Source note: Öğe numarası 89552 (89552-08200-01). Kaynaktaki Hydro xy kelime içi boşlukları ayrıştırılmış içerik adlarında birleştirildi; ham liste korundu. Yağlı cilt rutini bağlamı: https://www.nivea.com.tr/makaleler/cilt-sorunlari/akne/siyah-noktalardan-nasil-kurtulunur', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'ALCOHOL DENAT.', 2
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'TRIETHYL CITRATE', 3
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'DIISOPROPYL SEBACATE', 4
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'SILICA', 5
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 6
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'ETHYLHEXYL SALICYLATE', 7
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'ETHYLHEXYL TRIAZONE', 8
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'BUTYL METHOXYDIBENZOYLMETHANE', 9
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'GLYCERIN', 10
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'PROPANEDIOL', 11
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER', 12
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'C12-15 ALKYL BENZOATE', 13
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'SODIUM CITRATE', 14
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE', 15
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'PERLITE', 16
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'TOCOPHEROL', 17
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 18
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 19
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'BIXA ORELLANA SEED EXTRACT', 20
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'CAPRYLYL GLYCOL', 21
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'CITRIC ACID', 22
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 23
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'DROMETRIZOLE TRISILOXANE', 24
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'HYDROXYACETOPHENONE', 25
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'HYDROXYETHYLCELLULOSE', 26
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'MALTODEXTRIN', 27
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'PENTYLENE GLYCOL', 28
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'SILICA SILYLATE', 29
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID', 30
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'TRIETHANOLAMINE', 31
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 32
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'ZINC PCA', 33
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'Parfum', 34
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'DIISOPROPYL SEBACATE', 2
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'SILICA', 3
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'ALCOHOL DENAT.', 4
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'ETHYLHEXYL SALICYLATE', 5
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'ETHYLHEXYL TRIAZONE', 6
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 7
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'DIISOPROPYL ADIPATE', 8
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'PEG-8', 9
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'DIPROPYLENE GLYCOL', 10
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER', 11
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'GLYCERIN', 12
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'DROMETRIZOLE TRISILOXANE', 13
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'ALUMINUM STARCH OCTENYLSUCCINATE', 14
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'BUTYL METHOXYDIBENZOYLMETHANE', 15
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE', 16
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'TOCOPHEROL', 17
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 18
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'ACRYLATES COPOLYMER', 19
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 20
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'BIXA ORELLANA SEED EXTRACT', 21
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'CAPRYLYL GLYCOL', 22
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'CITRIC ACID', 23
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'HYDROXYACETOPHENONE', 24
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'MALTODEXTRIN', 25
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'PENTAERYTHRITYL TETRA-DI-T-BUTYL HYDROXYHYDROCINNAMATE', 26
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'PENTYLENE GLYCOL', 27
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'SILICA SILYLATE', 28
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'SODIUM POLYACRYLATE', 29
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID', 30
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'TRIETHANOLAMINE', 31
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 32
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'ZINC PCA', 33
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'C12-15 ALKYL BENZOATE', 2
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'METHYLENE BIS-BENZOTRIAZOLYL TETRAMETHYLBUTYLPHENOL [NANO]', 3
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'CORN STARCH MODIFIED', 4
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 5
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'ETHYLHEXYL TRIAZONE', 6
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'POTASSIUM CETYL PHOSPHATE', 7
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'BRASSICA CAMPESTRIS/ALEURITES FORDII OIL COPOLYMER', 8
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'HYDROXYETHYL ACRYLATE/ SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER', 9
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', '1,2-HEXANEDIOL', 10
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 11
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'SILICA', 12
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'DECYL GLUCOSIDE', 13
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'GLYCOLIC ACID', 14
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'BORON NITRIDE', 15
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'SALICYLIC ACID', 16
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'TOCOPHERYL ACETATE', 17
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'PROPYLENE GLYCOL', 18
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'XANTHAN GUM', 19
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'SODIUM HYDROXIDE', 20
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'POLYSORBATE 60', 21
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'SORBITAN ISOSTEARATE', 22
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'ECTOIN', 23
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'MANNITOL', 24
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'XYLITOL', 25
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'RHAMNOSE', 26
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'GINKGO BILOBA LEAF EXTRACT', 27
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'FRUCTOOLIGOSACCHARIDES', 28
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'PROPYL GALLATE', 29
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 30
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'TOCOPHEROL', 31
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'LAMINARIA OCHROLEUCA EXTRACT', 32
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'Parfum', 33
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'C12-15 ALKYL BENZOATE', 2
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 3
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'ETHYLHEXYL TRIAZONE', 4
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'ORYZA SATIVA (RICE) STARCH (ORYZA SATIVA STARCH)', 5
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'Aqua', 6
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'PHENYLENE BIS-DIPHENYLTRIAZINE', 7
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'GLYCERIN', 8
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 9
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'POTASSIUM CETYL PHOSPHATE', 10
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'GLYCERYL LAURATE', 11
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'GLYCERYL STEARATE', 12
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'STEARYL ALCOHOL', 13
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'TAPIOCA STARCH', 14
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'VP/EICOSENE COPOLYMER', 15
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'BENZOIC ACID', 16
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 17
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'CAPRYLYL GLYCOL', 18
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'Parfum', 19
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'GLYCERYL BEHENATE', 20
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'GLYCERYL DIBEHENATE', 21
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'PPG-1-PEG-9 LAURYL GLYCOL ETHER', 22
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'RED 33 (CI 17200)', 23
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'TERPINEOL', 24
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'TOCOPHERYL GLUCOSIDE', 25
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'TRIBEHENIN', 26
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'VANILLIN', 27
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'XANTHAN GUM', 28
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'ZINC GLUCONATE', 29
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Alcohol Denat.', 2
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'C12-15 Alkyl Benzoate', 3
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Ethylhexyl Triazone', 4
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Dibutyl Adipate', 5
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Diethylamino Hydroxybenzoyl Hexyl Benzoate', 6
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Phenylbenzimidazole Sulfonic Acid', 7
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Tapioca Starch', 8
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Polyglyceryl-6 Stearate', 9
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Distarch Phosphate', 10
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Silica Dimethyl Silylate', 11
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Glycerin', 12
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Niacinamide', 13
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Carnitine', 14
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Glycyrrhiza Inflata Root Extract', 15
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Tocopheryl Acetate', 16
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Polyglyceryl-6 Behenate', 17
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Glyceryl Stearate', 18
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Cetearyl Alcohol', 19
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Copernicia Cerifera Cera', 20
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Hydroxyacetophenone', 21
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Decylene Glycol', 22
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Hydroxypropyl Methylcellulose', 23
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Hydroxypropyl Starch Phosphate', 24
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Xanthan Gum', 25
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Oryza Sativa Starch', 26
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Trisodium Ethylenediamine Disuccinate', 27
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Sodium Hydro xide', 28
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Phenoxyethanol', 29
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'Parfum', 30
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
    SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206' AS catalogue_key, 'combination' AS skin_type, 'Üretici: karma ve yağlı ciltler; Oil Control Fluid sürümü.' AS statement
    UNION ALL SELECT 'real-lrp-uvmune-oil-fluid-50ml-20261206', 'oily', 'Üretici: karma ve yağlı ciltler; Oil Control Fluid sürümü.'
    UNION ALL SELECT 'real-lrp-uvmune-oil-gel-50ml-20261206', 'oily', 'Üretici: hassas, yağlı ve güneş hassasiyeti olan ciltler; Gel-Cream sürümü.'
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'combination', 'Üretici: karma, yağlı ve akne eğilimli ciltler; SPF30.'
    UNION ALL SELECT 'real-bioderma-akn-mat-spf30-20261206', 'oily', 'Üretici: karma, yağlı ve akne eğilimli ciltler; SPF30.'
    UNION ALL SELECT 'real-avene-cleanance-spf50-50ml-20261206', 'oily', 'Üretici: yağlı ve akneye eğilimli ciltler.'
    UNION ALL SELECT 'real-nivea-derma-uv-spf50-40ml-20261206', 'oily', 'Üretici: sivilceye eğilimli ciltlerde yağlı görünüm kontrolü için matlaştırıcı yüz güneş koruyucu.'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-lrp-uvmune-oil-fluid-50ml-20261206', 'real-lrp-uvmune-oil-gel-50ml-20261206', 'real-bioderma-akn-mat-spf30-20261206', 'real-avene-cleanance-spf50-50ml-20261206', 'real-nivea-derma-uv-spf50-40ml-20261206')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
