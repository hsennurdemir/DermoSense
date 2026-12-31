/// Uses catalogue skin tags, not a medical suitability prediction.
bool matchesDiscoveryProduct({
  required String name,
  required String brand,
  required String category,
  required Iterable<String> skinTypes,
  String query = '',
  String selectedCategory = 'Tümü',
  String? skinType,
}) {
  return (skinType == null || skinTypes.contains(skinType)) &&
      (selectedCategory == 'Tümü' || selectedCategory == category) &&
      '$brand $name'.toLowerCase().contains(query.trim().toLowerCase());
}
