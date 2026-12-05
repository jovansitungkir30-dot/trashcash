import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/marketplace_item.dart';

/// Stores listings published from the scan flow. Persisted on the device with
/// shared_preferences (localStorage on web), so they survive page reloads.
class MarketplaceService {
  static const _key = 'marketplace_listings';
  static const _maxListings = 30;

  /// Bumped whenever listings change, so an open marketplace can reload.
  static final ValueNotifier<int> changes = ValueNotifier(0);

  static Future<List<MarketplaceItem>> loadListings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return [];
    try {
      return (jsonDecode(raw) as List)
          .map((e) => MarketplaceItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> _save(List<MarketplaceItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _key, jsonEncode(items.map((e) => e.toJson()).toList()));
  }

  /// Adds a listing at the top. Keeps only the newest [_maxListings].
  static Future<MarketplaceItem> addListing({
    required String title,
    required String price,
    required String weight,
    required Uint8List photo,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final item = MarketplaceItem(
      id: 'user_${DateTime.now().microsecondsSinceEpoch}',
      title: title,
      imageBase64: _thumbnail(photo),
      material: materialFor(title),
      price: price,
      weight: weight,
      seller: prefs.getString('user_name') ?? 'You',
      isUserListing: true,
    );
    final items = await loadListings();
    items.insert(0, item);
    await _save(items.take(_maxListings).toList());
    changes.value++;
    return item;
  }

  static Future<void> removeListing(String id) async {
    final items = await loadListings();
    items.removeWhere((e) => e.id == id);
    await _save(items);
    changes.value++;
  }

  /// Small JPEG so many listings fit in localStorage (~5 MB on web).
  static String? _thumbnail(Uint8List bytes) {
    try {
      final decoded = img.decodeImage(bytes);
      if (decoded == null) return null;
      final resized =
          decoded.width > 480 ? img.copyResize(decoded, width: 480) : decoded;
      return base64Encode(img.encodeJpg(resized, quality: 70));
    } catch (_) {
      return null;
    }
  }

  /// Maps the free-text waste type to a marketplace filter category.
  static String materialFor(String type) {
    final t = type.toLowerCase();
    bool has(List<String> words) => words.any(t.contains);
    if (has(['can', 'kaleng'])) return 'Cans';
    if (has(['paper', 'kertas', 'cardboard', 'kardus', 'newspaper', 'magazine'])) {
      return 'Paper';
    }
    if (has(['metal', 'iron', 'steel', 'besi', 'copper', 'aluminum', 'aluminium'])) {
      return 'Metal';
    }
    if (has(['plastic', 'plastik', 'pet', 'bottle', 'botol'])) return 'Plastic';
    return 'Other';
  }
}
