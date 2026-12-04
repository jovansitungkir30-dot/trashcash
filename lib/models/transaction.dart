class Transaction {
  final String id;
  final String type; // 'sell' atau 'buy'
  final String itemName;
  final String quantity;
  final String price;
  final String status; // 'completed', 'pending', 'batal'
  final DateTime date;
  final String buyerSeller;
  final String? imageUrl;

  Transaction({
    required this.id,
    required this.type,
    required this.itemName,
    required this.quantity,
    required this.price,
    required this.status,
    required this.date,
    required this.buyerSeller,
    this.imageUrl,
  });
}
