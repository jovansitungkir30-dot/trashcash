import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:gunadarma_hackathon/services/marketplace_service.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('published scan is stored and loaded back', () async {
    SharedPreferences.setMockInitialValues({'user_name': 'Demo User'});
    final photo = Uint8List.fromList(
        img.encodeJpg(img.Image(width: 800, height: 600), quality: 80));
    var notified = 0;
    MarketplaceService.changes.addListener(() => notified++);

    await MarketplaceService.addListing(
        title: 'Aluminum Cans',
        price: 'Rp 15,000',
        weight: '2 kg',
        photo: photo);

    final items = await MarketplaceService.loadListings();
    expect(items, hasLength(1));
    expect(items.first.title, 'Aluminum Cans');
    expect(items.first.material, 'Cans');
    expect(items.first.seller, 'Demo User');
    expect(items.first.imageBase64, isNotNull);
    expect(items.first.isUserListing, isTrue);
    expect(notified, 1);
  });
}
