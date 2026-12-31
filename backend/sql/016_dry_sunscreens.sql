-- 9 REAL ürün, 2026-12-06 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql. Ayrıca 008_product_skin_types.sql.
-- Kaynak veri: dry_sunscreens_2026-12-06.json
-- Su/parfümün açık eş anlamları sözlükle eşlenir; ham INCI ve formül kodu korunur.
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('DIISOPROPYL SEBACATE', 'REAL'),
('ALCOHOL DENAT.', 'REAL'),
('ETHYLHEXYL SALICYLATE', 'REAL'),
('ETHYLHEXYL TRIAZONE', 'REAL'),
('BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 'REAL'),
('DIISOPROPYL ADIPATE', 'REAL'),
('PEG-8', 'REAL'),
('DIPROPYLENE GLYCOL', 'REAL'),
('C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER', 'REAL'),
('GLYCERIN', 'REAL'),
('DROMETRIZOLE TRISILOXANE', 'REAL'),
('ALUMINUM STARCH OCTENYLSUCCINATE', 'REAL'),
('BUTYL METHOXYDIBENZOYLMETHANE', 'REAL'),
('METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE', 'REAL'),
('SILICA', 'REAL'),
('TOCOPHEROL', 'REAL'),
('DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 'REAL'),
('ACRYLATES COPOLYMER', 'REAL'),
('ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 'REAL'),
('CAPRYLYL GLYCOL', 'REAL'),
('HYDROXYACETOPHENONE', 'REAL'),
('PENTAERYTHRITYL TETRA-DI-T-BUTYL HYDROXYHYDROCINNAMATE', 'REAL'),
('SODIUM POLYACRYLATE', 'REAL'),
('TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID', 'REAL'),
('TRIETHANOLAMINE', 'REAL'),
('TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 'REAL'),
('Parfum', 'REAL'),
('TRIETHYL CITRATE', 'REAL'),
('PROPANEDIOL', 'REAL'),
('SODIUM CITRATE', 'REAL'),
('PERLITE', 'REAL'),
('CAPRYLIC/CAPRIC TRIGLYCERIDE', 'REAL'),
('CITRIC ACID', 'REAL'),
('HYDROXYETHYLCELLULOSE', 'REAL'),
('DIBUTYL ADIPATE', 'REAL'),
('HOMOSALATE', 'REAL'),
('TITANIUM DIOXIDE (CI 77891)', 'REAL'),
('SUCROSE LAURATE', 'REAL'),
('UNDECANE', 'REAL'),
('C20-22 ALKYL PHOSPHATE', 'REAL'),
('SODIUM STEAROYL GLUTAMATE', 'REAL'),
('C20-22 ALCOHOLS', 'REAL'),
('TRIDECANE', 'REAL'),
('CAPRYLOYL GLYCINE', 'REAL'),
('SODIUM HYDROXIDE', 'REAL'),
('ECTOIN', 'REAL'),
('MANNITOL', 'REAL'),
('XYLITOL', 'REAL'),
('RHAMNOSE', 'REAL'),
('SODIUM LAUROYL GLUTAMATE', 'REAL'),
('LYSINE', 'REAL'),
('MAGNESIUM CHLORIDE', 'REAL'),
('FRUCTOOLIGOSACCHARIDES', 'REAL'),
('HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 'REAL'),
('LAMINARIA OCHROLEUCA EXTRACT', 'REAL'),
('DICAPRYLYL CARBONATE', 'REAL'),
('C12-15 ALKYL BENZOATE', 'REAL'),
('DIETHYLHEXYL BUTAMIDO TRIAZONE', 'REAL'),
('POLYGLYCERYL-6 STEARATE', 'REAL'),
('BRASSICA CAMPESTRIS/ALEURITES FORDII OIL COPOLYMER', 'REAL'),
('1,2-HEXANEDIOL', 'REAL'),
('MICROCRYSTALLINE CELLULOSE', 'REAL'),
('POLYGLYCERYL-6 BEHENATE', 'REAL'),
('XANTHAN GUM', 'REAL'),
('CELLULOSE GUM', 'REAL'),
('O-CYMEN-5-OL', 'REAL'),
('PROPYLHEPTYL CAPRYLATE', 'REAL'),
('ETHYLHEXYL METHOXYCRYLENE', 'REAL'),
('LAUROYL LYSINE', 'REAL'),
('POLYSORBATE 60', 'REAL'),
('CETYL PHOSPHATE', 'REAL'),
('ARGININE', 'REAL'),
('BENTONITE', 'REAL'),
('METHOXYPHENYLIMINO DIMETHYLCYCLOHEXENYL ETHYL GLYCINATE', 'REAL'),
('SODIUM PHYTATE', 'REAL'),
('BIOSACCHARIDE GUM-4', 'REAL'),
('TRIMETHOXYBENZYL ACETYLSINAPATE', 'REAL'),
('SODIUM HYALURONATE', 'REAL'),
('AVENE THERMAL SPRING WATER (AVENE AQUA)', 'REAL'),
('ORYZA SATIVA (RICE) STARCH (ORYZA SATIVA STARCH)', 'REAL'),
('PHENYLENE BIS-DIPHENYLTRIAZINE', 'REAL'),
('GLYCERYL STEARATE', 'REAL'),
('POTASSIUM CETYL PHOSPHATE', 'REAL'),
('STEARYL ALCOHOL', 'REAL'),
('VP/EICOSENE COPOLYMER', 'REAL'),
('BENZOIC ACID', 'REAL'),
('GLYCERYL BEHENATE', 'REAL'),
('GLYCERYL DIBEHENATE', 'REAL'),
('PPG-1-PEG-9 LAURYL GLYCOL ETHER', 'REAL'),
('RED 33 (CI 17200)', 'REAL'),
('TOCOPHERYL GLUCOSIDE', 'REAL'),
('TRIBEHENIN', 'REAL'),
('METHYLENE BIS-BENZOTRIAZOLYL TETRAMETHYLBUTYLPHENOL [NANO]', 'REAL'),
('Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 'REAL'),
('Alcohol Denat.', 'REAL'),
('C10-18 TRIGLYCERIDES', 'REAL'),
('DECYL GLUCOSIDE', 'REAL'),
('PEG-100 STEARATE', 'REAL'),
('ASCOPHYLLUM NODOSUM EXTRACT', 'REAL'),
('DISODIUM EDTA', 'REAL'),
('PROPYLENE GLYCOL', 'REAL'),
('ISOPROPYL PALMITATE', 'REAL'),
('NIACINAMIDE', 'REAL'),
('PENTYLENE GLYCOL', 'REAL'),
('ZEA MAYS STARCH/CORN STARCH', 'REAL'),
('ORYZA SATIVA CERA/RICE BRAN WAX', 'REAL'),
('STEARIC ACID', 'REAL'),
('CERAMIDE NP', 'REAL'),
('CERAMIDE AP', 'REAL'),
('CERAMIDE EOP', 'REAL'),
('CARBOMER', 'REAL'),
('CETEARYL ALCOHOL', 'REAL'),
('BEHENTRIMONIUM METHOSULFATE', 'REAL'),
('SODIUM LAUROYL LACTYLATE', 'REAL'),
('MYRISTIC ACID', 'REAL'),
('CHOLESTEROL', 'REAL'),
('PALMITIC ACID', 'REAL'),
('PHYTOSPHINGOSINE', 'REAL'),
('Butyrospermum Parkii (Shea) Butter', 'REAL'),
('C12-15 Alkyl Benzoate', 'REAL'),
('Coco-Caprylate/Caprate', 'REAL'),
('Diethylamino Hydroxybenzoyl Hexyl Benzoate', 'REAL'),
('Ethylhexyl Salicylate', 'REAL'),
('Dimethicone', 'REAL'),
('Ethylhexyl Triazone', 'REAL'),
('Caprylic/Capric Triglyceride', 'REAL'),
('C13-15 Alkane', 'REAL'),
('Dipropylene Glycol', 'REAL'),
('Ethylhexyl Palmitate', 'REAL'),
('Ceteareth-20', 'REAL'),
('Caprylyl Methicone', 'REAL'),
('Cetearyl Olivate', 'REAL'),
('Polysorbate-20', 'REAL'),
('Sorbitan Olivate', 'REAL'),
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
('Lactobacillus Lysate', 'REAL'),
('Glycerin', 'REAL'),
('Avena Sativa Kernel Extract', 'REAL'),
('Beta-Glucan', 'REAL'),
('Propylene Glycol', 'REAL'),
('Myristic Acid', 'REAL'),
('Sodium Acrylates Copolymer', 'REAL'),
('PEG-7 Glyceryl Cocoate', 'REAL'),
('Sodium Lauroyl Lactylate', 'REAL'),
('Butylene Glycol', 'REAL'),
('Ceramide NP', 'REAL'),
('Ceramide AP', 'REAL'),
('Phytosphingosine', 'REAL'),
('Cholesterol', 'REAL'),
('Carbomer', 'REAL'),
('Palmitoyl Tripeptide-1', 'REAL'),
('Ceramide EOP', 'REAL'),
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
('Potassium Sorbate', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-lrp-uvmune-hydrating-50ml-20261206', 'Anthelios UVMune 400 Hydrating Cream SPF50+ 50 mL', 'La Roche-Posay', 'sunscreen', 'complete', 'https://www.laroche-posay.com.tr/anthelios-uvmune-400-hydrating-cream-spf50', '2026-12-06', 'AQUA / WATER / EAU ● DIISOPROPYL SEBACATE ● ALCOHOL DENAT. ● ETHYLHEXYL SALICYLATE ● ETHYLHEXYL TRIAZONE ● BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE ● DIISOPROPYL ADIPATE ● PEG-8 ● DIPROPYLENE GLYCOL ● C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER ● GLYCERIN ● DROMETRIZOLE TRISILOXANE ● ALUMINUM STARCH OCTENYLSUCCINATE ● BUTYL METHOXYDIBENZOYLMETHANE ● METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE ● SILICA ● TOCOPHEROL ● DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE ● ACRYLATES COPOLYMER ● ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER ● CAPRYLYL GLYCOL ● HYDROXYACETOPHENONE ● PENTAERYTHRITYL TETRA-DI-T-BUTYL HYDROXYHYDROCINNAMATE ● SODIUM POLYACRYLATE ● TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID ● TRIETHANOLAMINE ● TRISODIUM ETHYLENEDIAMINE DISUCCINATE ● PARFUM / FRAGRANCE
Source note: Cilt tipi kaynağı: https://www.laroche-posay.com.tr/article/cilt-tipinize-uygun-gunes-kremi-nasil-secilir ; kaynak listesindeki son boş madde imi ayrıştırmaya alınmadı.', 'REAL'),
('real-lrp-uvmune-fluid-50ml-20261206', 'Anthelios UVMune 400 Invisible Fluid SPF50+ 50 mL', 'La Roche-Posay', 'sunscreen', 'complete', 'https://www.laroche-posay.com.tr/anthelios-uvmune-400-fluid-yuz-gunes-kremi', '2026-12-06', 'AQUA / WATER / EAU ● ALCOHOL DENAT. ● TRIETHYL CITRATE ● DIISOPROPYL SEBACATE ● SILICA ● ETHYLHEXYL SALICYLATE ● BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE ● ETHYLHEXYL TRIAZONE ● BUTYL METHOXYDIBENZOYLMETHANE ● GLYCERIN ● PROPANEDIOL ● C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER ● SODIUM CITRATE ● METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE ● PERLITE ● TOCOPHEROL ● CAPRYLIC/CAPRIC TRIGLYCERIDE ● ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER ● CAPRYLYL GLYCOL ● CITRIC ACID ● DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE ● DROMETRIZOLE TRISILOXANE ● HYDROXYETHYLCELLULOSE ● TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID ● TRIETHANOLAMINE ● TRISODIUM ETHYLENEDIAMINE DISUCCINATE
Source note: Kaynak listesindeki son boş madde imi ayrıştırmaya alınmadı.', 'REAL'),
('real-bioderma-photoderm-cream-20261206', 'Photoderm Cream SPF50+', 'Bioderma', 'sunscreen', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/photoderm/cream-spf50', '2026-12-06', 'AQUA/WATER/EAU, DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE, DIBUTYL ADIPATE, DIISOPROPYL SEBACATE, HOMOSALATE, BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE, PROPANEDIOL, ETHYLHEXYL SALICYLATE, ETHYLHEXYL TRIAZONE, GLYCERIN, SILICA, TITANIUM DIOXIDE (CI 77891), SUCROSE LAURATE, UNDECANE, C20-22 ALKYL PHOSPHATE, SODIUM STEAROYL GLUTAMATE, C20-22 ALCOHOLS, SODIUM POLYACRYLATE, TRIDECANE, CAPRYLOYL GLYCINE, SODIUM HYDROXIDE, SODIUM CITRATE, CAPRYLYL GLYCOL, ECTOIN, MANNITOL, XYLITOL, RHAMNOSE, SODIUM LAUROYL GLUTAMATE, LYSINE, MAGNESIUM CHLORIDE, FRUCTOOLIGOSACCHARIDES, CAPRYLIC/CAPRIC TRIGLYCERIDE, TOCOPHEROL, HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL, LAMINARIA OCHROLEUCA EXTRACT.
Formula code: BI543', 'REAL'),
('real-bioderma-photoderm-lait-ultra-20261206', 'Photoderm Lait Ultra SPF50+ — Yüz ve Vücut', 'Bioderma', 'sunscreen', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/photoderm/lait-ultra-spf50', '2026-12-06', 'AQUA/WATER/EAU, DIBUTYL ADIPATE, DICAPRYLYL CARBONATE, C12-15 ALKYL BENZOATE, DIETHYLHEXYL BUTAMIDO TRIAZONE, BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE, PROPANEDIOL, BUTYL METHOXYDIBENZOYLMETHANE, ETHYLHEXYL TRIAZONE, POLYGLYCERYL-6 STEARATE, GLYCERIN, BRASSICA CAMPESTRIS/ALEURITES FORDII OIL COPOLYMER, C20-22 ALKYL PHOSPHATE, 1,2-HEXANEDIOL, C20-22 ALCOHOLS, MICROCRYSTALLINE CELLULOSE, POLYGLYCERYL-6 BEHENATE, SODIUM CITRATE, XANTHAN GUM, CELLULOSE GUM, CAPRYLYL GLYCOL, ECTOIN, MANNITOL, XYLITOL, O-CYMEN-5-OL, SODIUM HYDROXIDE, RHAMNOSE, CITRIC ACID, TOCOPHEROL, DIISOPROPYL SEBACATE, FRUCTOOLIGOSACCHARIDES, PROPYLHEPTYL CAPRYLATE, CAPRYLIC/CAPRIC TRIGLYCERIDE, LAMINARIA OCHROLEUCA EXTRACT.
Formula code: BI 2061', 'REAL'),
('real-bioderma-xdefense-fluid-20261206', 'Photoderm XDefense Ultra-Fluid SPF50+', 'Bioderma', 'sunscreen', 'complete', 'https://www.bioderma.com.tr/urunlerimiz/photoderm/xdefense-ultra-fluid-spf50', '2026-12-06', 'AQUA/WATER/EAU, C12-15 ALKYL BENZOATE, SILICA, GLYCERIN, BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE, BUTYL METHOXYDIBENZOYLMETHANE, ETHYLHEXYL METHOXYCRYLENE, DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE, DIISOPROPYL SEBACATE, LAUROYL LYSINE, PROPANEDIOL, DICAPRYLYL CARBONATE, 1,2-HEXANEDIOL, POLYSORBATE 60, CETYL PHOSPHATE, ARGININE, BENTONITE, HYDROXYACETOPHENONE, FRAGRANCE (PARFUM), CITRIC ACID, ECTOIN, MANNITOL, METHOXYPHENYLIMINO DIMETHYLCYCLOHEXENYL ETHYL GLYCINATE, SODIUM PHYTATE, XANTHAN GUM, XYLITOL, RHAMNOSE, O-CYMEN-5-OL, BIOSACCHARIDE GUM-4, TRIMETHOXYBENZYL ACETYLSINAPATE, SODIUM HYALURONATE, TOCOPHEROL.
Formula code: BI2118', 'REAL'),
('real-avene-cream-spf50-50ml-20261206', 'Cream SPF50+ Kuru Ciltler İçin Güneş Kremi 50 mL', 'Avène', 'sunscreen', 'complete', 'https://www.eau-thermale-avene.com.tr/p/cream-spf50-3282770149494-89ed5d25', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA). C12-15 ALKYL BENZOATE. DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE. ETHYLHEXYL TRIAZONE. GLYCERIN. ORYZA SATIVA (RICE) STARCH (ORYZA SATIVA STARCH). PHENYLENE BIS-DIPHENYLTRIAZINE. WATER (AQUA). BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE. GLYCERYL STEARATE. POTASSIUM CETYL PHOSPHATE. STEARYL ALCOHOL. VP/EICOSENE COPOLYMER. BENZOIC ACID. CAPRYLIC/CAPRIC TRIGLYCERIDE. CAPRYLYL GLYCOL. GLYCERYL BEHENATE. GLYCERYL DIBEHENATE. PPG-1-PEG-9 LAURYL GLYCOL ETHER. RED 33 (CI 17200). TOCOPHERYL GLUCOSIDE. TRIBEHENIN. XANTHAN GUM', 'REAL'),
('real-avene-antiage-spf50-50ml-20261206', 'Yaşlanma Karşıtı Güneş Bakımı SPF50+ 50 mL', 'Avène', 'sunscreen', 'complete', 'https://www.eau-thermale-avene.com.tr/p/yaslanma-karsiti-guenes-bakimi-spf-50-3282770072655-89ed5d25', '2026-12-06', 'AVENE THERMAL SPRING WATER (AVENE AQUA). C12-15 ALKYL BENZOATE. DICAPRYLYL CARBONATE. METHYLENE BIS-BENZOTRIAZOLYL TETRAMETHYLBUTYLPHENOL [NANO]. DIISOPROPYL ADIPATE. WATER (AQUA). SILICA. BIS-ETHYLHEXYLOXYPHENOLMETHOXYPHENYL TRIAZINE. DIETHYLHEXYL BUTAMIDO TRIAZONE. ALCOHOL (ALCOHOL DENAT). ALUMINUM STARCH OCTENYLSUCCINATE. BUTYL METHOXYDIBENZOYLMETHANE. C10-18 TRIGLYCERIDES. DECYL GLUCOSIDE. GLYCERYL STEARATE. PEG-100 STEARATE. POTASSIUM CETYL PHOSPHATE. ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER. ASCOPHYLLUM NODOSUM EXTRACT. BENZOIC ACID. CAPRYLIC/CAPRIC TRIGLYCERIDE. CAPRYLYL GLYCOL. DISODIUM EDTA. GLYCERYL BEHENATE. GLYCERYL DIBEHENATE. PROPYLENE GLYCOL. SODIUM HYDROXIDE. STEARYL ALCOHOL. TOCOPHEROL. TOCOPHERYL GLUCOSIDE. TRIBEHENIN. XANTHAN GUM
Source note: Kuru cilt sınıflandırma kaynağı: https://www.eau-thermale-avene.com.tr/tuem-aile/guenes-kremi/cok-kuru-ciltler-icin-guenes-bakimi ; ürün sayfasında hassas cilt bilgisi bulunur.', 'REAL'),
('real-cerave-face-spf50-52ml-20261206', 'Nemlendirici Yüz Kremi SPF50 52 mL', 'CeraVe', 'sunscreen', 'complete', 'https://www.cerave.com.tr/cilt-bakimi/nemlendirici-yuz-kremi-spf-50', '2026-12-06', 'AQUA/WATER,GLYCERIN,ISOPROPYL PALMITATE, IS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE,ETHYLHEXYL SALICYLATE,NIACINAMIDE,PENTYLENE GLYCOL,BUTYL METHOXYDIBENZOYLMETHANE,ETHYLHEXYL TRIAZONE,PROPANEDIOL,ZEA MAYS STARCH/CORN STARCH,POTASSIUM CETYL PHOSPHATE, DIISOPROPYL SEBACATE,ORYZA SATIVA CERA/RICE BRAN WAX,STEARIC ACID,CERAMIDE NP,CERAMIDE AP,CERAMIDE EOP,CARBOMER,GLYCERYL STEARATE,CETEARYL ALCOHOL,TRIETHANOLAMINE,BEHENTRIMONIUM METHOSULFATE,TRIETHYL CITRATE,SODIUM HYALURONATE,SODIUM POLYACRYLATE,SODIUM LAUROYL LACTYLATE, MYRISTIC ACID,CHOLESTEROL,PALMITIC ACID,TOCOPHEROL,CAPRYLYL GLYCOL,CITRIC ACID,TRISODIUM ETHYLENEDIAMINEDISUCCINATE,XANTHAN GUM,PHYTOSPHINGOSINE,ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER,BUTYROSPERMUM PARKII BUTTER/SHEA BUTTER,BENZOIC ACID,PEG-100 STEARATE.
Formula code: Y292332/1
Source note: Türkiye ham INCI aynen korunmuştur. IS-ETHYLHEXYLOXYPHENOL yazımı BIS-ETHYLHEXYLOXYPHENOL olarak; TRISODIUM ETHYLENEDIAMINEDISUCCINATE boşluğu düzeltilerek ayrıştırıldı. Aynı Y292332/1 formül kodlu resmî doğrulama: https://www.cerave.fr/nos-produits/hydratants/creme-hydratante-visage-spf50 ; kuru cilt kategori kaynağı: https://www.cerave.com.tr/cilt-bakimi/kuru-cilt', 'REAL'),
('real-creamco-everyday-spf50-20261206', 'Everyday SPF50 PA++++', 'Cream Co.', 'sunscreen', 'complete', 'https://creamco.com.tr/collections/gunes-koruyucu/products/everyday-spf', '2026-12-06', 'Aqua, C12-15 Alkyl Benzoate, Coco-Caprylate/Caprate, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Diethylamino Hydroxybenzoyl Hexyl Benzoate, Ethylhexyl Salicylate, Dimethicone, Ethylhexyl Triazone, Caprylic/Capric Triglyceride, C13-15 Alkane, Dipropylene Glycol, Ethylhexyl Palmitate, Ceteareth-20, Caprylyl Methicone, Cetearyl Olivate, Polysorbate-20, Sorbitan Olivate, Phenoxyethanol, Cetearyl Alcohol, Isopropyl Myristate, Niacinamide, Centella Asiatica Leaf Extract, Panthenol, Dimethicone/Vinyldimethicone Crosspolymer , Xanthan Gum, Palmitic Acid, Stearic Acid, Ethylhexylglycerin, Tocopheryl Acetate, Lactobacillus Lysate, Glycerin, Avena Sativa Kernel Extract, Beta-Glucan, Propylene Glycol, Myristic Acid, Sodium Acrylates Copolymer, PEG-7 Glyceryl Cocoate, Sodium Lauroyl Lactylate, Butylene Glycol, Ceramide NP, Ceramide AP, Phytosphingosine, Cholesterol, Carbomer, Palmitoyl Tripeptide-1, Ceramide EOP, Palmitoyl Tetrapeptide-7, Lecithin ,1,2-Hexanediol, Caprylyl Glycol, Glucose, Sodium Hyaluronate, Chondrus Crispus Extract, Hydroxypropyltrimonium Hyaluronate, Hydrolyzed Hyaluronic Acid, Sodium Acetylated Hyaluronate, Hyaluronic Acid, Sodium Hyaluronate Crosspolymer, Hydrolyzed Sodium Hyaluronate, Potassium Hyaluronate, Potassium Sorbate
Source note: Lecithin ile 1,2-Hexanediol arasındaki eksik boşluk açık içerik dizisinde ayrıştırıldı; ham liste korundu.', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-lrp-uvmune-hydrating-50ml-20261206' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'DIISOPROPYL SEBACATE', 2
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'ALCOHOL DENAT.', 3
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'ETHYLHEXYL SALICYLATE', 4
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'ETHYLHEXYL TRIAZONE', 5
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 6
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'DIISOPROPYL ADIPATE', 7
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'PEG-8', 8
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'DIPROPYLENE GLYCOL', 9
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER', 10
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'GLYCERIN', 11
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'DROMETRIZOLE TRISILOXANE', 12
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'ALUMINUM STARCH OCTENYLSUCCINATE', 13
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'BUTYL METHOXYDIBENZOYLMETHANE', 14
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE', 15
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'SILICA', 16
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'TOCOPHEROL', 17
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 18
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'ACRYLATES COPOLYMER', 19
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 20
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'CAPRYLYL GLYCOL', 21
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'HYDROXYACETOPHENONE', 22
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'PENTAERYTHRITYL TETRA-DI-T-BUTYL HYDROXYHYDROCINNAMATE', 23
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'SODIUM POLYACRYLATE', 24
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID', 25
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'TRIETHANOLAMINE', 26
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 27
    UNION ALL SELECT 'real-lrp-uvmune-hydrating-50ml-20261206', 'Parfum', 28
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'ALCOHOL DENAT.', 2
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'TRIETHYL CITRATE', 3
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'DIISOPROPYL SEBACATE', 4
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'SILICA', 5
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'ETHYLHEXYL SALICYLATE', 6
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 7
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'ETHYLHEXYL TRIAZONE', 8
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'BUTYL METHOXYDIBENZOYLMETHANE', 9
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'GLYCERIN', 10
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'PROPANEDIOL', 11
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'C12-22 ALKYL ACRYLATE/HYDROXYETHYLACRYLATE COPOLYMER', 12
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'SODIUM CITRATE', 13
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'METHOXYPROPYLAMINO CYCLOHEXENYLIDENE ETHOXYETHYLCYANOACETATE', 14
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'PERLITE', 15
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'TOCOPHEROL', 16
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 17
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 18
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'CAPRYLYL GLYCOL', 19
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'CITRIC ACID', 20
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 21
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'DROMETRIZOLE TRISILOXANE', 22
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'HYDROXYETHYLCELLULOSE', 23
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'TEREPHTHALYLIDENE DICAMPHOR SULFONIC ACID', 24
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'TRIETHANOLAMINE', 25
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 26
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 2
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'DIBUTYL ADIPATE', 3
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'DIISOPROPYL SEBACATE', 4
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'HOMOSALATE', 5
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 6
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'PROPANEDIOL', 7
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'ETHYLHEXYL SALICYLATE', 8
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'ETHYLHEXYL TRIAZONE', 9
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'GLYCERIN', 10
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'SILICA', 11
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'TITANIUM DIOXIDE (CI 77891)', 12
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'SUCROSE LAURATE', 13
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'UNDECANE', 14
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'C20-22 ALKYL PHOSPHATE', 15
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'SODIUM STEAROYL GLUTAMATE', 16
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'C20-22 ALCOHOLS', 17
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'SODIUM POLYACRYLATE', 18
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'TRIDECANE', 19
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'CAPRYLOYL GLYCINE', 20
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'SODIUM HYDROXIDE', 21
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'SODIUM CITRATE', 22
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'CAPRYLYL GLYCOL', 23
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'ECTOIN', 24
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'MANNITOL', 25
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'XYLITOL', 26
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'RHAMNOSE', 27
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'SODIUM LAUROYL GLUTAMATE', 28
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'LYSINE', 29
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'MAGNESIUM CHLORIDE', 30
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'FRUCTOOLIGOSACCHARIDES', 31
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 32
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'TOCOPHEROL', 33
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'HELIANTHUS ANNUUS (SUNFLOWER) SEED OIL', 34
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'LAMINARIA OCHROLEUCA EXTRACT', 35
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'DIBUTYL ADIPATE', 2
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'DICAPRYLYL CARBONATE', 3
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'C12-15 ALKYL BENZOATE', 4
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'DIETHYLHEXYL BUTAMIDO TRIAZONE', 5
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 6
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'PROPANEDIOL', 7
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'BUTYL METHOXYDIBENZOYLMETHANE', 8
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'ETHYLHEXYL TRIAZONE', 9
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'POLYGLYCERYL-6 STEARATE', 10
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'GLYCERIN', 11
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'BRASSICA CAMPESTRIS/ALEURITES FORDII OIL COPOLYMER', 12
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'C20-22 ALKYL PHOSPHATE', 13
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', '1,2-HEXANEDIOL', 14
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'C20-22 ALCOHOLS', 15
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'MICROCRYSTALLINE CELLULOSE', 16
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'POLYGLYCERYL-6 BEHENATE', 17
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'SODIUM CITRATE', 18
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'XANTHAN GUM', 19
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'CELLULOSE GUM', 20
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'CAPRYLYL GLYCOL', 21
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'ECTOIN', 22
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'MANNITOL', 23
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'XYLITOL', 24
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'O-CYMEN-5-OL', 25
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'SODIUM HYDROXIDE', 26
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'RHAMNOSE', 27
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'CITRIC ACID', 28
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'TOCOPHEROL', 29
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'DIISOPROPYL SEBACATE', 30
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'FRUCTOOLIGOSACCHARIDES', 31
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'PROPYLHEPTYL CAPRYLATE', 32
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 33
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'LAMINARIA OCHROLEUCA EXTRACT', 34
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'C12-15 ALKYL BENZOATE', 2
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'SILICA', 3
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'GLYCERIN', 4
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 5
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'BUTYL METHOXYDIBENZOYLMETHANE', 6
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'ETHYLHEXYL METHOXYCRYLENE', 7
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 8
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'DIISOPROPYL SEBACATE', 9
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'LAUROYL LYSINE', 10
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'PROPANEDIOL', 11
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'DICAPRYLYL CARBONATE', 12
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', '1,2-HEXANEDIOL', 13
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'POLYSORBATE 60', 14
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'CETYL PHOSPHATE', 15
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'ARGININE', 16
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'BENTONITE', 17
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'HYDROXYACETOPHENONE', 18
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'Parfum', 19
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'CITRIC ACID', 20
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'ECTOIN', 21
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'MANNITOL', 22
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'METHOXYPHENYLIMINO DIMETHYLCYCLOHEXENYL ETHYL GLYCINATE', 23
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'SODIUM PHYTATE', 24
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'XANTHAN GUM', 25
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'XYLITOL', 26
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'RHAMNOSE', 27
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'O-CYMEN-5-OL', 28
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'BIOSACCHARIDE GUM-4', 29
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'TRIMETHOXYBENZYL ACETYLSINAPATE', 30
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'SODIUM HYALURONATE', 31
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'TOCOPHEROL', 32
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'C12-15 ALKYL BENZOATE', 2
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'DIETHYLAMINO HYDROXYBENZOYL HEXYL BENZOATE', 3
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'ETHYLHEXYL TRIAZONE', 4
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'GLYCERIN', 5
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'ORYZA SATIVA (RICE) STARCH (ORYZA SATIVA STARCH)', 6
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'PHENYLENE BIS-DIPHENYLTRIAZINE', 7
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'Aqua', 8
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 9
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'GLYCERYL STEARATE', 10
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'POTASSIUM CETYL PHOSPHATE', 11
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'STEARYL ALCOHOL', 12
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'VP/EICOSENE COPOLYMER', 13
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'BENZOIC ACID', 14
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 15
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'CAPRYLYL GLYCOL', 16
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'GLYCERYL BEHENATE', 17
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'GLYCERYL DIBEHENATE', 18
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'PPG-1-PEG-9 LAURYL GLYCOL ETHER', 19
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'RED 33 (CI 17200)', 20
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'TOCOPHERYL GLUCOSIDE', 21
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'TRIBEHENIN', 22
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'XANTHAN GUM', 23
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'AVENE THERMAL SPRING WATER (AVENE AQUA)', 1
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'C12-15 ALKYL BENZOATE', 2
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'DICAPRYLYL CARBONATE', 3
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'METHYLENE BIS-BENZOTRIAZOLYL TETRAMETHYLBUTYLPHENOL [NANO]', 4
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'DIISOPROPYL ADIPATE', 5
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'Aqua', 6
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'SILICA', 7
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 8
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'DIETHYLHEXYL BUTAMIDO TRIAZONE', 9
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'Alcohol Denat.', 10
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'ALUMINUM STARCH OCTENYLSUCCINATE', 11
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'BUTYL METHOXYDIBENZOYLMETHANE', 12
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'C10-18 TRIGLYCERIDES', 13
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'DECYL GLUCOSIDE', 14
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'GLYCERYL STEARATE', 15
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'PEG-100 STEARATE', 16
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'POTASSIUM CETYL PHOSPHATE', 17
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 18
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'ASCOPHYLLUM NODOSUM EXTRACT', 19
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'BENZOIC ACID', 20
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'CAPRYLIC/CAPRIC TRIGLYCERIDE', 21
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'CAPRYLYL GLYCOL', 22
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'DISODIUM EDTA', 23
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'GLYCERYL BEHENATE', 24
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'GLYCERYL DIBEHENATE', 25
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'PROPYLENE GLYCOL', 26
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'SODIUM HYDROXIDE', 27
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'STEARYL ALCOHOL', 28
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'TOCOPHEROL', 29
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'TOCOPHERYL GLUCOSIDE', 30
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'TRIBEHENIN', 31
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'XANTHAN GUM', 32
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'GLYCERIN', 2
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'ISOPROPYL PALMITATE', 3
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'BIS-ETHYLHEXYLOXYPHENOL METHOXYPHENYL TRIAZINE', 4
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'ETHYLHEXYL SALICYLATE', 5
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'NIACINAMIDE', 6
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'PENTYLENE GLYCOL', 7
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'BUTYL METHOXYDIBENZOYLMETHANE', 8
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'ETHYLHEXYL TRIAZONE', 9
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'PROPANEDIOL', 10
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'ZEA MAYS STARCH/CORN STARCH', 11
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'POTASSIUM CETYL PHOSPHATE', 12
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'DIISOPROPYL SEBACATE', 13
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'ORYZA SATIVA CERA/RICE BRAN WAX', 14
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'STEARIC ACID', 15
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'CERAMIDE NP', 16
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'CERAMIDE AP', 17
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'CERAMIDE EOP', 18
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'CARBOMER', 19
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'GLYCERYL STEARATE', 20
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'CETEARYL ALCOHOL', 21
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'TRIETHANOLAMINE', 22
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'BEHENTRIMONIUM METHOSULFATE', 23
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'TRIETHYL CITRATE', 24
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'SODIUM HYALURONATE', 25
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'SODIUM POLYACRYLATE', 26
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'SODIUM LAUROYL LACTYLATE', 27
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'MYRISTIC ACID', 28
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'CHOLESTEROL', 29
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'PALMITIC ACID', 30
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'TOCOPHEROL', 31
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'CAPRYLYL GLYCOL', 32
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'CITRIC ACID', 33
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'TRISODIUM ETHYLENEDIAMINE DISUCCINATE', 34
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'XANTHAN GUM', 35
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'PHYTOSPHINGOSINE', 36
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'ACRYLATES/C10-30 ALKYL ACRYLATE CROSSPOLYMER', 37
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'Butyrospermum Parkii (Shea) Butter', 38
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'BENZOIC ACID', 39
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'PEG-100 STEARATE', 40
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Aqua', 1
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'C12-15 Alkyl Benzoate', 2
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Coco-Caprylate/Caprate', 3
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 4
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Diethylamino Hydroxybenzoyl Hexyl Benzoate', 5
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Ethylhexyl Salicylate', 6
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Dimethicone', 7
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Ethylhexyl Triazone', 8
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Caprylic/Capric Triglyceride', 9
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'C13-15 Alkane', 10
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Dipropylene Glycol', 11
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Ethylhexyl Palmitate', 12
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Ceteareth-20', 13
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Caprylyl Methicone', 14
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Cetearyl Olivate', 15
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Polysorbate-20', 16
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Sorbitan Olivate', 17
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Phenoxyethanol', 18
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Cetearyl Alcohol', 19
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Isopropyl Myristate', 20
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Niacinamide', 21
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Centella Asiatica Leaf Extract', 22
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Panthenol', 23
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Dimethicone/Vinyldimethicone Crosspolymer', 24
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Xanthan Gum', 25
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Palmitic Acid', 26
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Stearic Acid', 27
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Ethylhexylglycerin', 28
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Tocopheryl Acetate', 29
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Lactobacillus Lysate', 30
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Glycerin', 31
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Avena Sativa Kernel Extract', 32
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Beta-Glucan', 33
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Propylene Glycol', 34
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Myristic Acid', 35
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Sodium Acrylates Copolymer', 36
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'PEG-7 Glyceryl Cocoate', 37
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Sodium Lauroyl Lactylate', 38
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Butylene Glycol', 39
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Ceramide NP', 40
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Ceramide AP', 41
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Phytosphingosine', 42
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Cholesterol', 43
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Carbomer', 44
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Palmitoyl Tripeptide-1', 45
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Ceramide EOP', 46
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Palmitoyl Tetrapeptide-7', 47
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Lecithin', 48
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', '1,2-Hexanediol', 49
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Caprylyl Glycol', 50
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Glucose', 51
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Sodium Hyaluronate', 52
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Chondrus Crispus Extract', 53
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Hydroxypropyltrimonium Hyaluronate', 54
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Hydrolyzed Hyaluronic Acid', 55
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Sodium Acetylated Hyaluronate', 56
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Hyaluronic Acid', 57
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Sodium Hyaluronate Crosspolymer', 58
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Hydrolyzed Sodium Hyaluronate', 59
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Potassium Hyaluronate', 60
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'Potassium Sorbate', 61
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
    SELECT 'real-lrp-uvmune-hydrating-50ml-20261206' AS catalogue_key, 'dry' AS skin_type, 'Üreticinin cilt tipine göre seçim yazısı: kuru ve hassas ciltler için Hydrating Cream.' AS statement
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'dry', 'Üretici: tüm cilt tipleri; yüz güneş koruyucu.'
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'normal', 'Üretici: tüm cilt tipleri; yüz güneş koruyucu.'
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'combination', 'Üretici: tüm cilt tipleri; yüz güneş koruyucu.'
    UNION ALL SELECT 'real-lrp-uvmune-fluid-50ml-20261206', 'oily', 'Üretici: tüm cilt tipleri; yüz güneş koruyucu.'
    UNION ALL SELECT 'real-bioderma-photoderm-cream-20261206', 'dry', 'Üretici: kuru ciltler için güneş kremi.'
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'dry', 'Üretici: en hassas ciltler dahil tüm ciltler; yüz ve vücut.'
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'normal', 'Üretici: en hassas ciltler dahil tüm ciltler; yüz ve vücut.'
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'combination', 'Üretici: en hassas ciltler dahil tüm ciltler; yüz ve vücut.'
    UNION ALL SELECT 'real-bioderma-photoderm-lait-ultra-20261206', 'oily', 'Üretici: en hassas ciltler dahil tüm ciltler; yüz ve vücut.'
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'dry', 'Üretici: hassas ciltler dahil tüm cilt tipleri; renksiz Ultra-Fluid sürümü.'
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'normal', 'Üretici: hassas ciltler dahil tüm cilt tipleri; renksiz Ultra-Fluid sürümü.'
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'combination', 'Üretici: hassas ciltler dahil tüm cilt tipleri; renksiz Ultra-Fluid sürümü.'
    UNION ALL SELECT 'real-bioderma-xdefense-fluid-20261206', 'oily', 'Üretici: hassas ciltler dahil tüm cilt tipleri; renksiz Ultra-Fluid sürümü.'
    UNION ALL SELECT 'real-avene-cream-spf50-50ml-20261206', 'dry', 'Üretici: kuru ve hassas ciltler.'
    UNION ALL SELECT 'real-avene-antiage-spf50-50ml-20261206', 'dry', 'Üreticinin çok kuru ciltler için güneş bakımı kategorisinde listelenir.'
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'dry', 'Üretici Fransa sayfası: normal ve kuru ciltler; Türkiye kuru cilt ürünleri kategorisinde de listelenir.'
    UNION ALL SELECT 'real-cerave-face-spf50-52ml-20261206', 'normal', 'Üretici Fransa sayfası: normal ve kuru ciltler; Türkiye kuru cilt ürünleri kategorisinde de listelenir.'
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'dry', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'normal', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'combination', 'Üretici: tüm cilt tipleri.'
    UNION ALL SELECT 'real-creamco-everyday-spf50-20261206', 'oily', 'Üretici: tüm cilt tipleri.'
) AS s
JOIN products AS p ON p.catalogue_key = s.catalogue_key AND p.data_label = 'REAL'
WHERE NOT EXISTS (SELECT 1 FROM product_skin_types AS existing WHERE existing.product_id=p.id AND existing.skin_type=s.skin_type);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-lrp-uvmune-hydrating-50ml-20261206', 'real-lrp-uvmune-fluid-50ml-20261206', 'real-bioderma-photoderm-cream-20261206', 'real-bioderma-photoderm-lait-ultra-20261206', 'real-bioderma-xdefense-fluid-20261206', 'real-avene-cream-spf50-50ml-20261206', 'real-avene-antiage-spf50-50ml-20261206', 'real-cerave-face-spf50-52ml-20261206', 'real-creamco-everyday-spf50-20261206')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
