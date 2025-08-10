class Food {
  final String title;
  final String priceText; // e.g. "Rp\n68.321"
  final String imageAsset;
  final Object? heroTag;

  Food({
    required this.title,
    required this.priceText,
    required this.imageAsset,
    this.heroTag,
  });
}
