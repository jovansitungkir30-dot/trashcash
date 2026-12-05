class MarketplaceItem {
  final String id;
  final String title;

  /// Asset path (dummy data) or empty when [imageBase64] is used.
  final String image;

  /// Base64 JPEG thumbnail for items published from a scan.
  final String? imageBase64;
  final String material;
  final String price;
  final String weight;
  final String seller;

  /// True for items published by the user through the scan flow.
  final bool isUserListing;

  MarketplaceItem({
    required this.id,
    required this.title,
    this.image = '',
    this.imageBase64,
    required this.material,
    required this.price,
    required this.weight,
    required this.seller,
    this.isUserListing = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'image': image,
        'imageBase64': imageBase64,
        'material': material,
        'price': price,
        'weight': weight,
        'seller': seller,
        'isUserListing': isUserListing,
      };

  factory MarketplaceItem.fromJson(Map<String, dynamic> j) => MarketplaceItem(
        id: j['id'] as String,
        title: j['title'] as String? ?? '',
        image: j['image'] as String? ?? '',
        imageBase64: j['imageBase64'] as String?,
        material: j['material'] as String? ?? 'Other',
        price: j['price'] as String? ?? '',
        weight: j['weight'] as String? ?? '',
        seller: j['seller'] as String? ?? '',
        isUserListing: j['isUserListing'] as bool? ?? true,
      );
}
