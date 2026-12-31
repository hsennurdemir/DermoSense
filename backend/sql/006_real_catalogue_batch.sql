-- 6 REAL ürün, 2026-11-30 tarihinde incelenen resmî üretici INCI listeleri.
-- Ön koşul: 001_schema.sql ve 004_catalogue_source_metadata.sql.
-- Kaynaklar ve ham listeler: backend/catalogue/maruderm_batch_2026-11-30.json
-- Kullanıcı/yorum/puan eklemez. Tekrar çalıştırmak ürünleri çoğaltmaz.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO ingredients (inci_name, data_label) VALUES
('Aqua', 'REAL'),
('Glycerin', 'REAL'),
('Cocamidopropyl Betaine', 'REAL'),
('Lauryl Glucoside', 'REAL'),
('Panthenol', 'REAL'),
('Sodium Lauryl Glucose Carboxylate', 'REAL'),
('Cocamide MIPA', 'REAL'),
('Coco-Glucoside', 'REAL'),
('Sodium PCA', 'REAL'),
('C12-15 Alkyl Benzoate', 'REAL'),
('Sodium Benzoate', 'REAL'),
('Chamomilla Recutita (Matricaria) Flower Extract', 'REAL'),
('Aloe Barbadensis (Aloe Vera) Leaf Extract', 'REAL'),
('Potassium Sorbate', 'REAL'),
('Hydrolyzed Wheat Protein', 'REAL'),
('Hydrolyzed Soy Protein', 'REAL'),
('Hydrolyzed Corn Protein', 'REAL'),
('Tetrasodium EDTA', 'REAL'),
('Niacinamide', 'REAL'),
('Solidago Virgaurea (European Goldenrod) Extract', 'REAL'),
('Butyrospermum Parkii (Shea) Butter', 'REAL'),
('Sodium Hyaluronate', 'REAL'),
('Allantoin', 'REAL'),
('Urea', 'REAL'),
('Glycine', 'REAL'),
('Cetyl Stearate', 'REAL'),
('Caprylic/Capric Triglyceride', 'REAL'),
('Potassium Cetyl Phosphate', 'REAL'),
('Fructose', 'REAL'),
('Tocopherol Acetate', 'REAL'),
('Ethylhexylglycerin', 'REAL'),
('Dimethicone', 'REAL'),
('Tridecyl Salicylate', 'REAL'),
('Carbomer', 'REAL'),
('Inositol', 'REAL'),
('Phenoxyethanol', 'REAL'),
('Lactic Acid', 'REAL'),
('Stearic Acid', 'REAL'),
('Sodium Lactate', 'REAL'),
('Oryza Sativa (Rice) Seed Water', 'REAL'),
('Propylene Glycol', 'REAL'),
('Oryza Sativa (Rice) Extract', 'REAL'),
('Ceramide NP', 'REAL'),
('Inulin Lauryl Carbamate', 'REAL'),
('Sorbitol', 'REAL'),
('Proline', 'REAL'),
('Threonine', 'REAL'),
('Isoleucine', 'REAL'),
('Histidine', 'REAL'),
('Arginine', 'REAL'),
('Aspartic Acid', 'REAL'),
('PCA', 'REAL'),
('Alanine', 'REAL'),
('Citric Acid', 'REAL'),
('Serine', 'REAL'),
('Valine', 'REAL'),
('Phenylalanine', 'REAL'),
('Sodium Hydroxide', 'REAL'),
('Xanthan Gum', 'REAL'),
('PEG-7 Glyceryl Cocoate', 'REAL'),
('Squalane', 'REAL'),
('Bifida Ferment Lysate', 'REAL'),
('Butylene Glycol', 'REAL'),
('Lecithin', 'REAL'),
('Caprylyl Glycol', 'REAL'),
('Dimethiconol', 'REAL'),
('Cyclopentasiloxane', 'REAL'),
('Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 'REAL'),
('Zinc Oxide', 'REAL'),
('Ethylhexyl Triazone', 'REAL'),
('Camellia Sinensis (Green Tea) Leaf Extract', 'REAL'),
('Methylene Bis-Benzotriazolyl Tetramethylbutylphenol', 'REAL'),
('Ectoin', 'REAL'),
('Hydrolyzed Glycosaminoglycans', 'REAL'),
('Hydrolyzed Hyaluronic Acid', 'REAL'),
('Hyaluronic Acid', 'REAL'),
('Sodium Hyaluronate Crosspolymer', 'REAL'),
('Decyl Glucoside', 'REAL'),
('Cucumis Sativus (Cucumber) Fruit Extract', 'REAL'),
('Propanediol', 'REAL'),
('Maltodextrin', 'REAL'),
('Diethylamino Hydroxybenzoyl Hexyl Benzoate', 'REAL'),
('Camellia Sinensis Leaf Extract', 'REAL'),
('Tocopheryl Acetate', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE data_label = incoming.data_label;

INSERT INTO products
(catalogue_key, name, brand, category, ingredient_list_status,
 ingredient_source, ingredient_source_checked_on, ingredient_source_inci, data_label)
VALUES
('real-maruderm-gentle-cleanser-400ml-20261130', 'Hassas ve Atopik Ciltler İçin Yüz Temizleme Jeli 400 ML', 'Maruderm', 'cleanser', 'complete', 'https://www.maruderm.com/urunler/hassas-atopik-ciltler-icin-yuz-temizleme-jeli', '2026-11-30', 'Aqua (Water), Glycerin, Cocamidopropyl Betaine, Lauryl Glucoside, Panthenol, Sodium Lauryl Glucose Carboxylate, Cocamide MIPA, Coco-Glucoside, Sodium PCA, C12-15 Alkyl Benzoate, Sodium Benzoate, Chamomilla Recutita (Matricaria) Flower Extract, Aloe Barbadensis (Aloe Vera) Leaf Extract, Potassium Sorbate, Hydrolyzed Wheat Protein, Hydrolyzed Soy Protein, Hydrolyzed Corn Protein, Tetrasodium EDTA.', 'REAL'),
('real-maruderm-hyaluronic-cream-200ml-20261130', 'Hyalüronik Asit Nemlendirici Cilt Bakım Kremi 200 ML', 'Maruderm', 'moisturizer', 'complete', 'https://www.maruderm.com/urunler/hyaluronik-asit-nemlendirici-yuz-ve-vucut-cilt-bakim-kremi', '2026-11-30', 'Aqua (Water), Glycerin, Niacinamide, Solidago Virgaurea (European Goldenrod) Extract, Butyrospermum Parkii (Shea) Butter, Sodium Hyaluronate, Panthenol, Allantoin, Sodium PCA, Urea, Glycine, Cetyl Stearate, Caprylic/Capric Triglyceride, Potassium Cetyl Phosphate, Fructose, Tocopherol Acetate, Ethylhexylglycerin, Dimethicone, Tridecyl Salicylate, Carbomer, Inositol, Sodium Benzoate, Phenoxyethanol, Lactic Acid, Stearic Acid, Sodium Lactate.', 'REAL'),
('real-maruderm-rice-cream-50ml-20261130', 'Pirinç Özlü Aydınlatıcı Nemlendirici Krem 50 ML', 'Maruderm', 'moisturizer', 'complete', 'https://www.maruderm.com/urunler/pirinc-ozlu-aydinlatici-nemlendirici-krem', '2026-11-30', 'Aqua (Water), Oryza Sativa (Rice) Seed Water, Glycerin, Propylene Glycol, Oryza Sativa (Rice) Extract, Sodium Hyaluronate, Panthenol, Ceramide NP, Inulin Lauryl Carbamate, Sodium PCA, Sorbitol, Allantoin, Proline, Threonine, Isoleucine, Histidine, Arginine, Aspartic Acid, PCA, Glycine, Alanine, Citric Acid, Serine, Valine, Phenylalanine, Potassium Cetyl Phosphate, Sodium Benzoate, Sodium Hydroxide, Xanthan Gum, Potassium Sorbate, Phenoxyethanol, PEG-7 Glyceryl Cocoate, Sodium Lactate, Tetrasodium EDTA.', 'REAL'),
('real-maruderm-ceramide-cream-200ml-20261130', '%6 Panthenol Bariyer Onarıcı Ceramide Cilt Bakım Kremi 200 ML', 'Maruderm', 'moisturizer', 'complete', 'https://www.maruderm.com/urunler/bariyer-onarici-guclendirici-ceramide-cilt-bakim-kremi', '2026-11-30', 'Aqua (Water), Panthenol, Glycerin, Niacinamide, Butyrospermum Parkii (Shea) Butter, Ceramide NP, Squalane, Bifida Ferment Lysate, Allantoin, Sodium Hyaluronate, Sodium PCA, Inulin Lauryl Carbamate, Butylene Glycol, Potassium Cetyl Phosphate, Lecithin, Caprylyl Glycol, Ethylhexylglycerin, Caprylic/Capric Triglyceride, Dimethiconol, Sodium Hydroxide, Phenoxyethanol, Cyclopentasiloxane, Xanthan Gum, Tetrasodium EDTA.', 'REAL'),
('real-maruderm-spf50-cream-50ml-20261130', 'SPF 50+ Nemlendirici Güneş Kremi PA++++ 50 ML', 'Maruderm', 'sunscreen', 'complete', 'https://www.maruderm.com/urunler/spf-50-nemlendirici-gunes-kremi', '2026-11-30', 'Aqua (Water), Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Glycerin, Zinc Oxide, C12-15 Alkyl Benzoate, Ethylhexyl Triazone, Caprylic/Capric Triglyceride, Camellia Sinensis (Green Tea) Leaf Extract, Methylene Bis-Benzotriazolyl Tetramethylbutylphenol, Stearic Acid, Ectoin, Ceramide NP, Sodium Hyaluronate, Hydrolyzed Glycosaminoglycans, Hydrolyzed Hyaluronic Acid, Hyaluronic Acid, Sodium Hyaluronate Crosspolymer, Potassium Cetyl Phosphate, Inulin Lauryl Carbamate, Panthenol, Allantoin, Sodium Benzoate, Sodium PCA, Decyl Glucoside, Sodium Lactate, Cucumis Sativus (Cucumber) Fruit Extract, Arginine, Propanediol, Aspartic Acid, PCA, Glycine, Alanine, Maltodextrin, Propylene Glycol, Serine, Valine, Proline, Threonine, Isoleucine, Histidine, Phenylalanine, Xanthan Gum, Sodium Hydroxide, Potassium Sorbate, Lactic Acid, Tetrasodium EDTA.', 'REAL'),
('real-maruderm-spf30-spray-200ml-20261130', 'SPF 30+ Nemlendirici Güneş Spreyi PA++++ 200 ML', 'Maruderm', 'sunscreen', 'complete', 'https://www.maruderm.com/urunler/spf-30-nemlendirici-ve-koruyucu-gunes-spreyi', '2026-11-30', 'Aqua (Water), Glycerin, Zinc Oxide, C12-15 Alkyl Benzoate, Ethylhexyl Triazone, Caprylic/Capric Triglyceride, Diethylamino Hydroxybenzoyl Hexyl Benzoate, Stearic Acid, Methylene Bis-Benzotriazolyl Tetramethylbutylphenol, Sodium Hyaluronate, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Camellia Sinensis Leaf Extract, Tocopheryl Acetate, Inulin Lauryl Carbamate, Potassium Cetyl Phosphate, Xanthan Gum, Decyl Glucoside, Arginine, Aspartic Acid, PCA, Glycine, Alanine, Propylene Glycol, Serine, Valine, Proline, Threonine, Isoleucine, Histidine, Phenylalanine, Sodium PCA, Sodium Lactate, Lactic Acid, Sodium Benzoate, Potassium Sorbate.', 'REAL')
AS incoming ON DUPLICATE KEY UPDATE catalogue_key = incoming.catalogue_key;

INSERT INTO product_ingredients (product_id, ingredient_id, ingredient_position, data_label)
SELECT p.id, i.id, source_list.pos, 'REAL'
FROM (
    SELECT 'real-maruderm-gentle-cleanser-400ml-20261130' AS product_key, 'Aqua' AS inci, 1 AS pos
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Glycerin', 2
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Cocamidopropyl Betaine', 3
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Lauryl Glucoside', 4
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Panthenol', 5
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Sodium Lauryl Glucose Carboxylate', 6
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Cocamide MIPA', 7
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Coco-Glucoside', 8
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Sodium PCA', 9
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'C12-15 Alkyl Benzoate', 10
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Sodium Benzoate', 11
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Chamomilla Recutita (Matricaria) Flower Extract', 12
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Aloe Barbadensis (Aloe Vera) Leaf Extract', 13
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Potassium Sorbate', 14
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Hydrolyzed Wheat Protein', 15
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Hydrolyzed Soy Protein', 16
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Hydrolyzed Corn Protein', 17
    UNION ALL SELECT 'real-maruderm-gentle-cleanser-400ml-20261130', 'Tetrasodium EDTA', 18
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Aqua', 1
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Glycerin', 2
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Niacinamide', 3
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Solidago Virgaurea (European Goldenrod) Extract', 4
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Butyrospermum Parkii (Shea) Butter', 5
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Sodium Hyaluronate', 6
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Panthenol', 7
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Allantoin', 8
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Sodium PCA', 9
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Urea', 10
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Glycine', 11
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Cetyl Stearate', 12
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Caprylic/Capric Triglyceride', 13
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Potassium Cetyl Phosphate', 14
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Fructose', 15
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Tocopherol Acetate', 16
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Ethylhexylglycerin', 17
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Dimethicone', 18
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Tridecyl Salicylate', 19
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Carbomer', 20
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Inositol', 21
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Sodium Benzoate', 22
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Phenoxyethanol', 23
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Lactic Acid', 24
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Stearic Acid', 25
    UNION ALL SELECT 'real-maruderm-hyaluronic-cream-200ml-20261130', 'Sodium Lactate', 26
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Aqua', 1
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Oryza Sativa (Rice) Seed Water', 2
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Glycerin', 3
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Propylene Glycol', 4
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Oryza Sativa (Rice) Extract', 5
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Sodium Hyaluronate', 6
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Panthenol', 7
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Ceramide NP', 8
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Inulin Lauryl Carbamate', 9
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Sodium PCA', 10
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Sorbitol', 11
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Allantoin', 12
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Proline', 13
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Threonine', 14
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Isoleucine', 15
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Histidine', 16
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Arginine', 17
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Aspartic Acid', 18
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'PCA', 19
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Glycine', 20
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Alanine', 21
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Citric Acid', 22
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Serine', 23
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Valine', 24
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Phenylalanine', 25
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Potassium Cetyl Phosphate', 26
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Sodium Benzoate', 27
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Sodium Hydroxide', 28
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Xanthan Gum', 29
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Potassium Sorbate', 30
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Phenoxyethanol', 31
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'PEG-7 Glyceryl Cocoate', 32
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Sodium Lactate', 33
    UNION ALL SELECT 'real-maruderm-rice-cream-50ml-20261130', 'Tetrasodium EDTA', 34
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Aqua', 1
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Panthenol', 2
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Glycerin', 3
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Niacinamide', 4
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Butyrospermum Parkii (Shea) Butter', 5
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Ceramide NP', 6
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Squalane', 7
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Bifida Ferment Lysate', 8
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Allantoin', 9
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Sodium Hyaluronate', 10
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Sodium PCA', 11
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Inulin Lauryl Carbamate', 12
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Butylene Glycol', 13
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Potassium Cetyl Phosphate', 14
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Lecithin', 15
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Caprylyl Glycol', 16
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Ethylhexylglycerin', 17
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Caprylic/Capric Triglyceride', 18
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Dimethiconol', 19
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Sodium Hydroxide', 20
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Phenoxyethanol', 21
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Cyclopentasiloxane', 22
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Xanthan Gum', 23
    UNION ALL SELECT 'real-maruderm-ceramide-cream-200ml-20261130', 'Tetrasodium EDTA', 24
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Aqua', 1
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 2
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Glycerin', 3
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Zinc Oxide', 4
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'C12-15 Alkyl Benzoate', 5
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Ethylhexyl Triazone', 6
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Caprylic/Capric Triglyceride', 7
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Camellia Sinensis (Green Tea) Leaf Extract', 8
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Methylene Bis-Benzotriazolyl Tetramethylbutylphenol', 9
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Stearic Acid', 10
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Ectoin', 11
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Ceramide NP', 12
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Sodium Hyaluronate', 13
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Hydrolyzed Glycosaminoglycans', 14
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Hydrolyzed Hyaluronic Acid', 15
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Hyaluronic Acid', 16
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Sodium Hyaluronate Crosspolymer', 17
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Potassium Cetyl Phosphate', 18
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Inulin Lauryl Carbamate', 19
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Panthenol', 20
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Allantoin', 21
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Sodium Benzoate', 22
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Sodium PCA', 23
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Decyl Glucoside', 24
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Sodium Lactate', 25
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Cucumis Sativus (Cucumber) Fruit Extract', 26
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Arginine', 27
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Propanediol', 28
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Aspartic Acid', 29
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'PCA', 30
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Glycine', 31
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Alanine', 32
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Maltodextrin', 33
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Propylene Glycol', 34
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Serine', 35
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Valine', 36
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Proline', 37
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Threonine', 38
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Isoleucine', 39
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Histidine', 40
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Phenylalanine', 41
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Xanthan Gum', 42
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Sodium Hydroxide', 43
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Potassium Sorbate', 44
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Lactic Acid', 45
    UNION ALL SELECT 'real-maruderm-spf50-cream-50ml-20261130', 'Tetrasodium EDTA', 46
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Aqua', 1
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Glycerin', 2
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Zinc Oxide', 3
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'C12-15 Alkyl Benzoate', 4
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Ethylhexyl Triazone', 5
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Caprylic/Capric Triglyceride', 6
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Diethylamino Hydroxybenzoyl Hexyl Benzoate', 7
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Stearic Acid', 8
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Methylene Bis-Benzotriazolyl Tetramethylbutylphenol', 9
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Sodium Hyaluronate', 10
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine', 11
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Camellia Sinensis Leaf Extract', 12
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Tocopheryl Acetate', 13
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Inulin Lauryl Carbamate', 14
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Potassium Cetyl Phosphate', 15
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Xanthan Gum', 16
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Decyl Glucoside', 17
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Arginine', 18
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Aspartic Acid', 19
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'PCA', 20
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Glycine', 21
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Alanine', 22
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Propylene Glycol', 23
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Serine', 24
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Valine', 25
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Proline', 26
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Threonine', 27
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Isoleucine', 28
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Histidine', 29
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Phenylalanine', 30
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Sodium PCA', 31
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Sodium Lactate', 32
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Lactic Acid', 33
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Sodium Benzoate', 34
    UNION ALL SELECT 'real-maruderm-spf30-spray-200ml-20261130', 'Potassium Sorbate', 35
) AS source_list
JOIN products AS p ON p.catalogue_key = source_list.product_key AND p.data_label = 'REAL'
JOIN ingredients AS i ON i.inci_name = source_list.inci
WHERE NOT EXISTS (
    SELECT 1 FROM product_ingredients AS existing
    WHERE existing.product_id = p.id AND existing.ingredient_id = i.id
);

COMMIT;

SELECT p.name, p.category, p.data_label, COUNT(pi.ingredient_id) AS ingredient_count
FROM products AS p JOIN product_ingredients AS pi ON pi.product_id = p.id
WHERE p.catalogue_key IN ('real-maruderm-gentle-cleanser-400ml-20261130', 'real-maruderm-hyaluronic-cream-200ml-20261130', 'real-maruderm-rice-cream-50ml-20261130', 'real-maruderm-ceramide-cream-200ml-20261130', 'real-maruderm-spf50-cream-50ml-20261130', 'real-maruderm-spf30-spray-200ml-20261130')
GROUP BY p.id, p.name, p.category, p.data_label ORDER BY p.category, p.name;
