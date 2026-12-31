-- 9 REAL ürün, 2026-12-06 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: oily_moisturizers_2026-12-06.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('Isononyl Isononanoate', 'REAL'),
('Caprylic/Capric Triglyceride', 'REAL'),
('Glycerin', 'REAL'),
('Propylene Glycol Dibenzoate', 'REAL'),
('Sodium Acrylates Copolymer', 'REAL'),
('Lecithin', 'REAL'),
('Sodium PCA', 'REAL'),
('Erythritol', 'REAL'),
('Chondrus Crispus', 'REAL'),
('Panthenol', 'REAL'),
('Butylene Glycol', 'REAL'),
('Propanediol', 'REAL'),
('Hydrolyzed Glycosaminoglycans', 'REAL'),
('Sodium Hyaluronate', 'REAL'),
('Hydrolyzed Hyaluronic Acid', 'REAL'),
('Hyaluronic Acid', 'REAL'),
('Sodium Hyaluronate Crosspolymer', 'REAL'),
('Phenoxyethanol', 'REAL'),
('Ethylhexylglycerin', 'REAL'),
('Saccharide Isomerate', 'REAL'),
('Sodium Citrate', 'REAL'),
('Bellis Perennis (Daisy) Flower Extract', 'REAL'),
('Ascorbyl Tetraisopalmitate', 'REAL'),
('Niacinamide', 'REAL'),
('Pisum Sativum Extract', 'REAL'),
('Chamomilla Recutita Extract', 'REAL'),
('Xanthan Gum', 'REAL'),
('NIACINAMIDE', 'REAL'),
('GLYCERIN', 'REAL'),
('CETEARYL ISONONANOATE', 'REAL'),
('C14-22 ALCOHOLS', 'REAL'),
('ISOPROPYL MYRISTATE', 'REAL'),
('ZEA MAYS STARCH/CORN STARCH', 'REAL'),
('CERAMIDE NP', 'REAL'),
('CERAMIDE AP', 'REAL'),
('CERAMIDE EOP', 'REAL'),
('CARBOMER', 'REAL'),
('CETEARYL ALCOHOL', 'REAL'),
('BEHENTRIMONIUM METHOSULFATE', 'REAL'),
('TRIETHYL CITRATE', 'REAL'),
('SILICA', 'REAL'),
('SODIUM HYDROXIDE', 'REAL'),
('SODIUM HYALURONATE', 'REAL'),
('SODIUM LAUROYL LACTYLATE', 'REAL'),
('CHOLESTEROL', 'REAL'),
('PHENOXYETHANOL', 'REAL'),
('CITRIC ACID', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL'),
('TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 'REAL'),
('XANTHAN GUM', 'REAL'),
('PHYTOSPHINGOSINE', 'REAL'),
('POLYACRYLATE CROSSPOLYMER-6', 'REAL'),
('BENZOIC ACID', 'REAL'),
('C12-20 ALKYL GLUCOSIDE', 'REAL'),
('DIMETHICONE', 'REAL'),
('ISOCETYL STEARATE', 'REAL'),
('ALCOHOL DENAT.', 'REAL'),
('SILICA [NANO] / SILICA', 'REAL'),
('DIMETHICONE/VINYL DIMETHICONE CROSSPOLYMER', 'REAL'),
('ACRYLAMIDE/SODIUM ACRYLOYLDIMETHYLTAURATE COPOLYMER', 'REAL'),
('METHYL METHACRYLATE CROSSPOLYMER', 'REAL'),
('BUTYLENE GLYCOL', 'REAL'),
('PEG-100 STEARATE', 'REAL'),
('COCAMIDE MEA', 'REAL'),
('SARCOSINE', 'REAL'),
('GLYCERYL STEARATE', 'REAL'),
('TRIETHANOLAMINE', 'REAL'),
('ISOHEXADECANE', 'REAL'),
('PERLITE', 'REAL'),
('CAPRYLOYL SALICYLIC ACID', 'REAL'),
('TETRASODIUM EDTA', 'REAL'),
('PENTYLENE GLYCOL', 'REAL'),
('POLYSORBATE 80', 'REAL'),
('ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 'REAL'),
('SALICYLIC ACID', 'REAL'),
('Parfum', 'REAL'),
('PROPYLENE GLYCOL', 'REAL'),
('OCTYLDODECANOL', 'REAL'),
('AMMONIUM POLYACRYLDIMETHYLTAURAMIDE / AMMONIUM POLYACRYLOYLDIMETHYL TAURATE', 'REAL'),
('ZINC PCA', 'REAL'),
('SILICA SILYLATE', 'REAL'),
('CARNOSINE', 'REAL'),
('DISODIUM EDTA', 'REAL'),
('ACRYLATES COPOLYMER', 'REAL'),
('CETYL ALCOHOL', 'REAL'),
('TOCOPHEROL', 'REAL'),
('DIPROPYLENE GLYCOL', 'REAL'),
('ZINC GLUCONATE', 'REAL'),
('COCO-CAPRYLATE/CAPRATE', 'REAL'),
('VINYL DIMETHICONE/METHICONE SILSESQUIOXANE CROSSPOLYMER', 'REAL'),
('CAPRYLIC/CAPRIC TRIGLYCERIDE', 'REAL'),
('ARACHIDYL ALCOHOL', 'REAL'),
('BEHENYL ALCOHOL', 'REAL'),
('SODIUM POLYACRYLATE', 'REAL'),
('GLYCYRRHETINIC ACID', 'REAL'),
('ARACHIDYL GLUCOSIDE', 'REAL'),
('BAKUCHIOL', 'REAL'),
('LAMINARIA OCHROLEUCA EXTRACT', 'REAL'),
('MANNITOL', 'REAL'),
('XYLITOL', 'REAL'),
('SODIUM METABISULFITE', 'REAL'),
('RHAMNOSE', 'REAL'),
('GINKGO BILOBA LEAF EXTRACT', 'REAL'),
('FRUCTOOLIGOSACCHARIDES', 'REAL'),
('AVENE THERMAL SPRING WATER (AVENE AQUA)', 'REAL'),
('PROPANEDIOL', 'REAL'),
('TRIETHYLHEXANOIN', 'REAL'),
('BLUE 1 (CI 42090)', 'REAL'),
('CETEARYL OLIVATE', 'REAL'),
('DIGLYCERIN', 'REAL'),
('GLYCERYL LAURATE', 'REAL'),
('HYDROXYETHYL ACRYLATE/SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER', 'REAL'),
('HYDROXYPROPYL STARCH PHOSPHATE', 'REAL'),
('LENS ESCULENTA (LENTIL) SEED EXTRACT (LENS ESCULENTA SEED EXTRACT)', 'REAL'),
('PEG-30 DIPOLYHYDROXYSTEARATE', 'REAL'),
('POLYGLYCERIN-3', 'REAL'),
('POLYSORBATE 60', 'REAL'),
('POTASSIUM HYDROXIDE', 'REAL'),
('SODIUM BENZOATE', 'REAL'),
('SORBITAN ISOSTEARATE', 'REAL'),
('SORBITAN OLIVATE', 'REAL'),
('TOCOPHERYL GLUCOSIDE', 'REAL'),
('TRIDECETH-6', 'REAL'),
('VITIS VINIFERA (GRAPE) FRUIT WATER', 'REAL'),
('ISOSTEARYL ISOSTEARATE', 'REAL'),
('OCTYLDODECYL MYRISTATE', 'REAL'),
('SQUALANE', 'REAL'),
('MICROCRYSTALLINE CELLULOSE', 'REAL'),
('BENZYL ALCOHOL', 'REAL'),
('CELLULOSE GUM', 'REAL'),
('VITIS VINIFERA (GRAPE) JUICE', 'REAL'),
('ALOE BARBADENSIS LEAF JUICE POWDER', 'REAL'),
('HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 'REAL'),
('DEHYDROACETIC ACID', 'REAL'),
('SODIUM PHYTATE', 'REAL'),
('SODIUM CARBOXYMETHYL BETA-GLUCAN', 'REAL'),
('POTASSIUM SORBATE', 'REAL'),
('CYCLOPENTASILOXANE', 'REAL'),
('CYCLOHEXASILOXANE', 'REAL'),
('POLYMETHYLSILSESQUIOXANE', 'REAL'),
('PEG-10 DIMETHICONE', 'REAL'),
('HDI/TRIMETHYLOL HEXYLLACTONE CROSSPOLYMER', 'REAL'),
('SODIUM CHLORIDE', 'REAL'),
('C30-45 ALKYL CETEARYL DIMETHICONE CROSSPOLYMER', 'REAL'),
('DODECYL GALLATE', 'REAL'),
('PYRIDOXINE HCL', 'REAL'),
('FOMES OFFICINALIS (MUSHROOM) EXTRACT', 'REAL'),
('PEG-40 HYDROGENATED CASTOR OIL', 'REAL'),
('Paraffinum Liquidum', 'REAL'),
('Myristyl Alcohol', 'REAL'),
('Alcohol Denat.', 'REAL'),
('Myristyl Myristate', 'REAL'),
('Palmitic Acid', 'REAL'),
('Glyceryl Stearate', 'REAL'),
('Stearic Acid', 'REAL'),
('Cera Microcristallina', 'REAL'),
('Hydrogenated Coco-Glycerides', 'REAL'),
('Simmondsia Chinensis Seed Oil', 'REAL'),
('Tocopheryl Acetate', 'REAL'),
('Lanolin Alcohol', 'REAL'),
('Myristic Acid', 'REAL'),
('Arachidic Acid', 'REAL'),
('Oleic Acid', 'REAL'),
('Polyglyceryl-2 Caprate', 'REAL'),
('Dimethicone', 'REAL'),
('Carbomer', 'REAL'),
('Sodium Hydroxide', 'REAL'),
('Linalool', 'REAL'),
('Citronellol', 'REAL'),
('Alpha-Isomethyl Ionone', 'REAL'),
('Benzyl Alcohol', 'REAL'),
('Limonene', 'REAL'),
('Benzyl Salicylate', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-creamco-moisturizer-20261206', 'Moisturizer', 'Cream Co.', 'moisturizer', 'complete', 'https://creamco.com.tr/products/moisturizer', '2026-12-06', 'Aqua, Isononyl Isononanoate, Caprylic/Capric Triglyceride, Glycerin, Propylene Glycol Dibenzoate, Sodium Acrylates Copolymer, Lecithin, Sodium PCA, Erythritol, Chondrus Crispus, Panthenol, Butylene Glycol, Propanediol, Hydrolyzed Glycosaminoglycans, Sodium Hyaluronate, Hydrolyzed Hyaluronic Acid, Hyaluronic Acid, Sodium Hyaluronate Crosspolymer, Phenoxyethanol, Ethylhexylglycerin, Saccharide Isomerate, Sodium Citrate, Bellis Perennis (Daisy) Flower Extract, Ascorbyl Tetraisopalmitate, Niacinamide, Pisum Sativum Extract, Chamomilla Recutita Extract, Xanthan Gum', 'REAL'),
('real-cerave-oil-control-20261206', 'Yağlanma Karşıtı Nemlendirici Yüz Kremi', 'CeraVe', 'moisturizer', 'complete', 'https://www.cerave.com.tr/cilt-bakimi/yaglanma-karsiti-nemlendirici-yuz-kremi', '2026-12-06', 'AQUA/WATER, NIACINAMIDE, GLYCERIN, CETEARYL ISONONANOATE, C14-22 ALCOHOLS, ISOPROPYL MYRISTATE, ZEA MAYS STARCH/CORN STARCH, CERAMIDE NP, CERAMIDE AP, CERAMIDE EOP, CARBOMER, CETEARYL ALCOHOL, BEHENTRIMONIUM METHOSULFATE, TRIETHYL CITRATE, SILICA, SODIUM HYDROXIDE, SODIUM HYALURONATE, SODIUM LAUROYL LACTYLATE, CHOLESTEROL, PHENOXYETHANOL, CITRIC ACID, CAPRYLYL GLYCOL, TRISODIUM ETHYLENEDIAMINE DISUCCINATE, XANTHAN GUM, PHYTOSPHINGOSINE, POLYACRYLATE CROSSPOLYMER-6, BENZOIC ACID, C12-20 ALKYL GLUCOSIDE.', 'REAL'),
('real-lrp-effaclar-mat-fr-20261206', 'Effaclar Mat+ 40 mL — FR B46451/6', 'La Roche-Posay', 'moisturizer', 'complete', 'https://www.laroche-posay.fr/gammes/visage/effaclar/effaclar-mat-/3337872413025.html?geo=false', '2026-12-06', 'AQUA / WATER • GLYCERIN • DIMETHICONE • ISOCETYL STEARATE • ALCOHOL DENAT. • SILICA [NANO] / SILICA • DIMETHICONE/VINYL DIMETHICONE CROSSPOLYMER • ACRYLAMIDE/SODIUM ACRYLOYLDIMETHYLTAURATE COPOLYMER • METHYL METHACRYLATE CROSSPOLYMER • BUTYLENE GLYCOL • PEG-100 STEARATE • COCAMIDE MEA • SARCOSINE • GLYCERYL STEARATE • TRIETHANOLAMINE • ISOHEXADECANE • PERLITE • CAPRYLOYL SALICYLIC ACID • TETRASODIUM EDTA • PENTYLENE GLYCOL • POLYSORBATE 80 • ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER • SALICYLIC ACID • PARFUM / FRAGRANCE
Formula code: B46451/6
Source note: Kaynak pazarı: Fransa. Türkiye ambalajı doğrulanmadı. Eski UK sayfasındaki Cyclopentasiloxane ile başlayan liste bu formülle birleştirilmedi. EAN 3337872413025.', 'REAL'),
('real-lrp-effaclar-k-plus-20261206', 'Effaclar K+ Sebum Düzenleyici Bakım Kremi', 'La Roche-Posay', 'moisturizer', 'complete', 'https://www.laroche-posay.com.tr/yagli-ciltler-icin-effaclar-k-sebum-duzenleyici-krem', '2026-12-06', 'AQUA / WATER • PROPYLENE GLYCOL • OCTYLDODECANOL • DIMETHICONE • PEG-100 STEARATE • GLYCERYL STEARATE • SALICYLIC ACID • AMMONIUM POLYACRYLDIMETHYLTAURAMIDE / AMMONIUM POLYACRYLOYLDIMETHYL TAURATE • ZINC PCA • SARCOSINE • SODIUM HYDROXIDE • SILICA • SILICA SILYLATE • PERLITE • CARNOSINE • DISODIUM EDTA • CAPRYLOYL SALICYLIC ACID • XANTHAN GUM • PENTYLENE GLYCOL • ACRYLATES COPOLYMER • CETYL ALCOHOL • BUTYLENE GLYCOL • TOCOPHEROL • PARFUM / FRAGRANCE
Source note: Salisilik asit ve LHA içeren bakım kremidir; yalnızca temel nemlendirici olarak tanımlanmaz.', 'REAL'),
('real-bioderma-sebium-sensitive-20261206', 'Sébium Sensitive', 'Bioderma', 'moisturizer', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/sebium/sensitive', '2026-12-06', 'AQUA/WATER/EAU, GLYCERIN, METHYL METHACRYLATE CROSSPOLYMER, DIPROPYLENE GLYCOL, ZINC GLUCONATE, COCO-CAPRYLATE/CAPRATE, VINYL DIMETHICONE/METHICONE SILSESQUIOXANE CROSSPOLYMER, CAPRYLIC/CAPRIC TRIGLYCERIDE, ARACHIDYL ALCOHOL, BEHENYL ALCOHOL, POLYACRYLATE CROSSPOLYMER-6, SODIUM POLYACRYLATE, GLYCYRRHETINIC ACID, PROPYLENE GLYCOL, ARACHIDYL GLUCOSIDE, BAKUCHIOL, LAMINARIA OCHROLEUCA EXTRACT, MANNITOL, XYLITOL, SODIUM METABISULFITE, RHAMNOSE, GINKGO BILOBA LEAF EXTRACT, TOCOPHEROL, FRUCTOOLIGOSACCHARIDES, FRAGRANCE (PARFUM).
Formula code: BI 728
Source note: Yağlı cilt rutin kaynağı: https://www.bioderma.com.tr/sebium-foaming-gel-active-sivilce-akne-temizleme-jeli ; akne eğilimi ayrı bir cilt özelliğidir.', 'REAL'),
('real-avene-cleanance-aqua-gel-20261206', 'Cleanance Aqua Gel', 'Avène', 'moisturizer', 'complete', 'https://www.eau-thermale-avene.com.tr/p/cleanance-aqua-gel-aqua-cream-in-gel-3282770146394-89ed5d25', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA). PROPANEDIOL. PENTYLENE GLYCOL. GLYCERIN. WATER (AQUA). TRIETHYLHEXANOIN. NIACINAMIDE. ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER. BLUE 1 (CI 42090). CAPRYLIC/CAPRIC TRIGLYCERIDE. CAPRYLYL GLYCOL. CETEARYL OLIVATE. DIGLYCERIN. FRAGRANCE (PARFUM). GLYCERYL LAURATE. HYDROXYETHYL ACRYLATE/SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER. HYDROXYPROPYL STARCH PHOSPHATE. LENS ESCULENTA (LENTIL) SEED EXTRACT (LENS ESCULENTA SEED EXTRACT). PEG-30 DIPOLYHYDROXYSTEARATE. POLYGLYCERIN-3. POLYSORBATE 60. POTASSIUM HYDROXIDE. SODIUM BENZOATE. SORBITAN ISOSTEARATE. SORBITAN OLIVATE. TOCOPHERYL GLUCOSIDE. TRIDECETH-6', 'REAL'),
('real-caudalie-vinohydra-gel-60ml-20261206', 'VinoHydra Nemlendirici Jel 60 mL', 'Caudalie', 'moisturizer', 'complete', 'https://tr.caudalie.com/p/439/nemlendirici-jel-vinohydra-439.html', '2026-12-06', 'AQUA/WATER/EAU, GLYCERIN, VITIS VINIFERA (GRAPE) FRUIT WATER, ISOSTEARYL ISOSTEARATE, OCTYLDODECYL MYRISTATE, SQUALANE, MICROCRYSTALLINE CELLULOSE, CAPRYLIC/CAPRIC TRIGLYCERIDE, BENZYL ALCOHOL, XANTHAN GUM, CARBOMER, CELLULOSE GUM, CAPRYLYL GLYCOL, VITIS VINIFERA (GRAPE) JUICE, SODIUM HYALURONATE, SODIUM HYDROXIDE, ALOE BARBADENSIS LEAF JUICE POWDER, HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL, TOCOPHEROL, CITRIC ACID, DEHYDROACETIC ACID, SODIUM PHYTATE, SODIUM CARBOXYMETHYL BETA-GLUCAN, SODIUM BENZOATE, POTASSIUM SORBATE, PARFUM (FRAGRANCE).
Formula code: 288/048', 'REAL'),
('real-bioderma-sebium-mat-sa-20261206', 'Sébium Mat Control 30 mL — SA BI 724', 'Bioderma', 'moisturizer', 'complete', 'https://www.bioderma.sa/our-products/sebium/mat-control', '2026-12-06', 'AQUA/WATER/EAU, GLYCERIN, CYCLOPENTASILOXANE, METHYL METHACRYLATE CROSSPOLYMER, CYCLOHEXASILOXANE, DIPROPYLENE GLYCOL, POLYMETHYLSILSESQUIOXANE, PEG-10 DIMETHICONE, HDI/TRIMETHYLOL HEXYLLACTONE CROSSPOLYMER, BUTYLENE GLYCOL, SODIUM CHLORIDE, VINYL DIMETHICONE/METHICONE SILSESQUIOXANE CROSSPOLYMER, C30-45 ALKYL CETEARYL DIMETHICONE CROSSPOLYMER, ZINC GLUCONATE, DISODIUM EDTA, SALICYLIC ACID, MANNITOL, XYLITOL, RHAMNOSE, XANTHAN GUM, SODIUM HYDROXIDE, DODECYL GALLATE, PYRIDOXINE HCL, FOMES OFFICINALIS (MUSHROOM) EXTRACT, PEG-40 HYDROGENATED CASTOR OIL, PHENOXYETHANOL, FRAGRANCE (PARFUM).
Formula code: BI 724
Source note: Sebamed yerine seçildi. Tam INCI kaynağı: üreticinin Suudi Arabistan sayfası. Türkiye sayfasında tam liste görüntülenemedi: https://www.bioderma.com.tr/urunlerimiz/sebium/mat-control ; Türkiye ambalajı doğrulanmadan aynı formül varsayılmamalı.', 'REAL'),
('real-nivea-soft-300ml-20261206', 'Soft Nemlendirici Bakım Kremi 300 mL', 'Nivea', 'moisturizer', 'complete', 'https://www.nivea.com.tr/products/nivea/nivea-universal-cremes/nivea-universal-cremes/ncrm-soft/nsft-soft/nsft-jar-300-ml/89063', '2026-12-06', 'Aqua, Glycerin, Paraffinum L iq uidum, Myristyl Alcohol, Butylene Glycol, Alcohol Denat., Myristyl Myristate, Palmitic Acid, Glyceryl Stearate, Stearic Acid, Cera Microcristallina, Hydro genated Coco-Glycerides, Simmondsia Chinensis Seed Oil, Tocopheryl Acetate, Lanolin Alcohol (Eucerit®), Myristic Acid, Arachidic Acid, Oleic Acid, Polyglyceryl-2 Caprate, Dimethicone, Carbomer, Sodium Hydro xide, Phenoxyethanol, Linalool, Citronellol, Alpha-Isomethyl Ionone, Benzyl Alcohol, Limonene, Benzyl Salicylate, Parfum
Source note: Öğe numarası 89063 (89063-08200-41). Ham metindeki L iq uidum, Hydro genated ve Hydro xide kelime içi boşlukları ayrıştırılmış INCI adlarında düzeltildi. Eucerit ticari işareti Lanolin Alcohol adından ayrıldı.', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-creamco-moisturizer-20261206' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Isononyl Isononanoate', 2
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Caprylic/Capric Triglyceride', 3
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Glycerin', 4
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Propylene Glycol Dibenzoate', 5
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Sodium Acrylates Copolymer', 6
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Lecithin', 7
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Sodium PCA', 8
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Erythritol', 9
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Chondrus Crispus', 10
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Panthenol', 11
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Butylene Glycol', 12
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Propanediol', 13
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Hydrolyzed Glycosaminoglycans', 14
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Sodium Hyaluronate', 15
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Hydrolyzed Hyaluronic Acid', 16
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Hyaluronic Acid', 17
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Sodium Hyaluronate Crosspolymer', 18
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Phenoxyethanol', 19
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Ethylhexylglycerin', 20
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Saccharide Isomerate', 21
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Sodium Citrate', 22
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Bellis Perennis (Daisy) Flower Extract', 23
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Ascorbyl Tetraisopalmitate', 24
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Niacinamide', 25
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Pisum Sativum Extract', 26
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Chamomilla Recutita Extract', 27
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'Xanthan Gum', 28
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'NIACINAMIDE', 2
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'GLYCERIN', 3
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'CETEARYL ISONONANOATE', 4
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'C14-22 ALCOHOLS', 5
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'ISOPROPYL MYRISTATE', 6
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'ZEA MAYS STARCH/CORN STARCH', 7
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'CERAMIDE NP', 8
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'CERAMIDE AP', 9
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'CERAMIDE EOP', 10
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'CARBOMER', 11
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'CETEARYL ALCOHOL', 12
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'BEHENTRIMONIUM METHOSULFATE', 13
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'TRIETHYL CITRATE', 14
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'SILICA', 15
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'SODIUM HYDROXIDE', 16
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'SODIUM HYALURONATE', 17
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'SODIUM LAUROYL LACTYLATE', 18
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'CHOLESTEROL', 19
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'PHENOXYETHANOL', 20
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'CITRIC ACID', 21
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'CAPRYLYL GLYCOL', 22
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 23
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'XANTHAN GUM', 24
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'PHYTOSPHINGOSINE', 25
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'POLYACRYLATE CROSSPOLYMER-6', 26
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'BENZOIC ACID', 27
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'C12-20 ALKYL GLUCOSIDE', 28
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'DIMETHICONE', 3
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'ISOCETYL STEARATE', 4
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'ALCOHOL DENAT.', 5
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'SILICA [NANO] / SILICA', 6
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'DIMETHICONE/VINYL DIMETHICONE CROSSPOLYMER', 7
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'ACRYLAMIDE/SODIUM ACRYLOYLDIMETHYLTAURATE COPOLYMER', 8
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'METHYL METHACRYLATE CROSSPOLYMER', 9
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'BUTYLENE GLYCOL', 10
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'PEG-100 STEARATE', 11
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'COCAMIDE MEA', 12
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'SARCOSINE', 13
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'GLYCERYL STEARATE', 14
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'TRIETHANOLAMINE', 15
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'ISOHEXADECANE', 16
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'PERLITE', 17
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'CAPRYLOYL SALICYLIC ACID', 18
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'TETRASODIUM EDTA', 19
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'PENTYLENE GLYCOL', 20
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'POLYSORBATE 80', 21
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 22
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'SALICYLIC ACID', 23
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'Parfum', 24
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'PROPYLENE GLYCOL', 2
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'OCTYLDODECANOL', 3
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'DIMETHICONE', 4
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'PEG-100 STEARATE', 5
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'GLYCERYL STEARATE', 6
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'SALICYLIC ACID', 7
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'AMMONIUM POLYACRYLDIMETHYLTAURAMIDE / AMMONIUM POLYACRYLOYLDIMETHYL TAURATE', 8
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'ZINC PCA', 9
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'SARCOSINE', 10
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'SODIUM HYDROXIDE', 11
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'SILICA', 12
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'SILICA SILYLATE', 13
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'PERLITE', 14
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'CARNOSINE', 15
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'DISODIUM EDTA', 16
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'CAPRYLOYL SALICYLIC ACID', 17
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'XANTHAN GUM', 18
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'PENTYLENE GLYCOL', 19
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'ACRYLATES COPOLYMER', 20
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'CETYL ALCOHOL', 21
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'BUTYLENE GLYCOL', 22
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'TOCOPHEROL', 23
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'Parfum', 24
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'METHYL METHACRYLATE CROSSPOLYMER', 3
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'DIPROPYLENE GLYCOL', 4
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'ZINC GLUCONATE', 5
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'COCO-CAPRYLATE/CAPRATE', 6
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'VINYL DIMETHICONE/METHICONE SILSESQUIOXANE CROSSPOLYMER', 7
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 8
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'ARACHIDYL ALCOHOL', 9
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'BEHENYL ALCOHOL', 10
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'POLYACRYLATE CROSSPOLYMER-6', 11
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'SODIUM POLYACRYLATE', 12
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'GLYCYRRHETINIC ACID', 13
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'PROPYLENE GLYCOL', 14
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'ARACHIDYL GLUCOSIDE', 15
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'BAKUCHIOL', 16
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'LAMINARIA OCHROLEUCA EXTRACT', 17
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'MANNITOL', 18
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'XYLITOL', 19
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'SODIUM METABISULFITE', 20
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'RHAMNOSE', 21
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'GINKGO BILOBA LEAF EXTRACT', 22
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'TOCOPHEROL', 23
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'FRUCTOOLIGOSACCHARIDES', 24
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'Parfum', 25
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'PROPANEDIOL', 2
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'PENTYLENE GLYCOL', 3
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'GLYCERIN', 4
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'Aqua', 5
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'TRIETHYLHEXANOIN', 6
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'NIACINAMIDE', 7
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 8
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'BLUE 1 (CI 42090)', 9
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 10
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'CAPRYLYL GLYCOL', 11
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'CETEARYL OLIVATE', 12
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'DIGLYCERIN', 13
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'Parfum', 14
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'GLYCERYL LAURATE', 15
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'HYDROXYETHYL ACRYLATE/SODIUM ACRYLOYLDIMETHYL TAURATE COPOLYMER', 16
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'HYDROXYPROPYL STARCH PHOSPHATE', 17
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'LENS ESCULENTA (LENTIL) SEED EXTRACT (LENS ESCULENTA SEED EXTRACT)', 18
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'PEG-30 DIPOLYHYDROXYSTEARATE', 19
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'POLYGLYCERIN-3', 20
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'POLYSORBATE 60', 21
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'POTASSIUM HYDROXIDE', 22
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'SODIUM BENZOATE', 23
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'SORBITAN ISOSTEARATE', 24
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'SORBITAN OLIVATE', 25
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'TOCOPHERYL GLUCOSIDE', 26
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'TRIDECETH-6', 27
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'VITIS VINIFERA (GRAPE) FRUIT WATER', 3
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'ISOSTEARYL ISOSTEARATE', 4
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'OCTYLDODECYL MYRISTATE', 5
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'SQUALANE', 6
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'MICROCRYSTALLINE CELLULOSE', 7
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 8
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'BENZYL ALCOHOL', 9
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'XANTHAN GUM', 10
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'CARBOMER', 11
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'CELLULOSE GUM', 12
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'CAPRYLYL GLYCOL', 13
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'VITIS VINIFERA (GRAPE) JUICE', 14
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'SODIUM HYALURONATE', 15
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'SODIUM HYDROXIDE', 16
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'ALOE BARBADENSIS LEAF JUICE POWDER', 17
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 18
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'TOCOPHEROL', 19
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'CITRIC ACID', 20
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'DEHYDROACETIC ACID', 21
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'SODIUM PHYTATE', 22
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'SODIUM CARBOXYMETHYL BETA-GLUCAN', 23
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'SODIUM BENZOATE', 24
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'POTASSIUM SORBATE', 25
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'Parfum', 26
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'CYCLOPENTASILOXANE', 3
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'METHYL METHACRYLATE CROSSPOLYMER', 4
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'CYCLOHEXASILOXANE', 5
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'DIPROPYLENE GLYCOL', 6
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'POLYMETHYLSILSESQUIOXANE', 7
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'PEG-10 DIMETHICONE', 8
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'HDI/TRIMETHYLOL HEXYLLACTONE CROSSPOLYMER', 9
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'BUTYLENE GLYCOL', 10
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'SODIUM CHLORIDE', 11
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'VINYL DIMETHICONE/METHICONE SILSESQUIOXANE CROSSPOLYMER', 12
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'C30-45 ALKYL CETEARYL DIMETHICONE CROSSPOLYMER', 13
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'ZINC GLUCONATE', 14
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'DISODIUM EDTA', 15
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'SALICYLIC ACID', 16
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'MANNITOL', 17
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'XYLITOL', 18
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'RHAMNOSE', 19
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'XANTHAN GUM', 20
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'SODIUM HYDROXIDE', 21
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'DODECYL GALLATE', 22
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'PYRIDOXINE HCL', 23
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'FOMES OFFICINALIS (MUSHROOM) EXTRACT', 24
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'PEG-40 HYDROGENATED CASTOR OIL', 25
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'PHENOXYETHANOL', 26
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'Parfum', 27
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Glycerin', 2
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Paraffinum Liquidum', 3
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Myristyl Alcohol', 4
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Butylene Glycol', 5
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Alcohol Denat.', 6
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Myristyl Myristate', 7
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Palmitic Acid', 8
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Glyceryl Stearate', 9
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Stearic Acid', 10
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Cera Microcristallina', 11
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Hydrogenated Coco-Glycerides', 12
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Simmondsia Chinensis Seed Oil', 13
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Tocopheryl Acetate', 14
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Lanolin Alcohol', 15
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Myristic Acid', 16
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Arachidic Acid', 17
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Oleic Acid', 18
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Polyglyceryl-2 Caprate', 19
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Dimethicone', 20
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Carbomer', 21
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Sodium Hydroxide', 22
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Phenoxyethanol', 23
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Linalool', 24
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Citronellol', 25
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Alpha-Isomethyl Ionone', 26
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Benzyl Alcohol', 27
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Limonene', 28
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Benzyl Salicylate', 29
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'Parfum', 30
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
    SELECT 'real-creamco-moisturizer-20261206' AS catalogue_key, 'dry' AS skin_type, 'Üretici: tüm cilt tipleri; su bazlı yüz nemlendiricisi.' AS statement
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'normal', 'Üretici: tüm cilt tipleri; su bazlı yüz nemlendiricisi.'
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'combination', 'Üretici: tüm cilt tipleri; su bazlı yüz nemlendiricisi.'
    UNION ALL SELECT 'real-creamco-moisturizer-20261206', 'oily', 'Üretici: tüm cilt tipleri; su bazlı yüz nemlendiricisi.'
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'combination', 'Üretici: karma ve yağlı ciltler.'
    UNION ALL SELECT 'real-cerave-oil-control-20261206', 'oily', 'Üretici: karma ve yağlı ciltler.'
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'combination', 'Üretici Fransa sayfası: karma ve yağlı ciltler.'
    UNION ALL SELECT 'real-lrp-effaclar-mat-fr-20261206', 'oily', 'Üretici Fransa sayfası: karma ve yağlı ciltler.'
    UNION ALL SELECT 'real-lrp-effaclar-k-plus-20261206', 'oily', 'Üretici: yağlı ve akneye eğilim gösterebilen ciltler.'
    UNION ALL SELECT 'real-bioderma-sebium-sensitive-20261206', 'oily', 'Üreticinin yağlı ve akne eğilimli cilt rutinindeki nemlendirici bakım ürünü; akneli ve hassas ciltler.'
    UNION ALL SELECT 'real-avene-cleanance-aqua-gel-20261206', 'oily', 'Üretici: yağlı ve akneye eğilimli ciltlerde matlaştırıcı nemlendirici bakım.'
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'combination', 'Üretici sayfası cilt tipi: karma yağlı cilt.'
    UNION ALL SELECT 'real-caudalie-vinohydra-gel-60ml-20261206', 'oily', 'Üretici sayfası cilt tipi: karma yağlı cilt.'
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'combination', 'Üretici: karma ve yağlı ciltler; matlaştırıcı nemlendirici bakım.'
    UNION ALL SELECT 'real-bioderma-sebium-mat-sa-20261206', 'oily', 'Üretici: karma ve yağlı ciltler; matlaştırıcı nemlendirici bakım.'
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'dry', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'normal', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'combination', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-nivea-soft-300ml-20261206', 'oily', 'Üretici: tüm cilt tipleri.'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-creamco-moisturizer-20261206', 'real-cerave-oil-control-20261206', 'real-lrp-effaclar-mat-fr-20261206', 'real-lrp-effaclar-k-plus-20261206', 'real-bioderma-sebium-sensitive-20261206', 'real-avene-cleanance-aqua-gel-20261206', 'real-caudalie-vinohydra-gel-60ml-20261206', 'real-bioderma-sebium-mat-sa-20261206', 'real-nivea-soft-300ml-20261206')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
