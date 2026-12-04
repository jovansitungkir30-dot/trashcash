import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

class ScanIdea {
  final String title;
  final String estimatedPrice;
  const ScanIdea(this.title, this.estimatedPrice);
}

class ScanResult {
  final String type;
  final double weight;
  final String unit;
  final String price;
  final List<ScanIdea> ideas;
  const ScanResult({
    required this.type,
    required this.weight,
    required this.unit,
    required this.price,
    required this.ideas,
  });

  factory ScanResult.fromJson(Map<String, dynamic> j) => ScanResult(
        type: j['type'] as String? ?? 'Not detected',
        weight: (j['weight'] as num?)?.toDouble() ?? 0,
        unit: j['unit'] as String? ?? 'kg',
        price: j['price'] as String? ?? '',
        ideas: ((j['ideas'] as List?) ?? [])
            .map((i) => ScanIdea(
                  (i['title'] ?? '').toString(),
                  (i['estimatedPrice'] ?? '').toString(),
                ))
            .toList(),
      );
}

class ScanService {
  /// Memanggil /api/scan di host yang sama (Vercel). Melempar Exception bila gagal.
  static Future<ScanResult> scan(Uint8List imageBytes) async {
    final uri = Uri.base.resolve('/api/scan');
    final res = await http
        .post(
          uri,
          headers: {'content-type': 'application/json'},
          body: jsonEncode({'image': base64Encode(imageBytes)}),
        )
        .timeout(const Duration(seconds: 45));

    Map<String, dynamic> body;
    try {
      body = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      throw Exception('Scan service is unavailable.');
    }
    if (res.statusCode != 200) {
      throw Exception(body['error'] ?? 'Scan failed (${res.statusCode}).');
    }
    return ScanResult.fromJson(body);
  }
}
