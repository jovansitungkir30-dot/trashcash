import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gunadarma_hackathon/app_styles.dart';
import 'package:gunadarma_hackathon/models/marketplace_item.dart';
import 'package:gunadarma_hackathon/services/marketplace_service.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  String _selectedFilter = 'All';
  String _query = '';
  final Set<String> _cart = {};

  // Data dummy
  static final List<MarketplaceItem> _dummyItems = [
    MarketplaceItem(id: '1', title: 'PET Plastic Bottles', image: 'lib/assets/images/botolplastik1.jpg', material: 'Plastic', price: 'Rp 5.000', weight: '1 kg', seller: 'Recycling Shop'),
    MarketplaceItem(id: '2', title: 'Clear Plastic Bottles', image: 'lib/assets/images/botolplastik2.jpg', material: 'Plastic', price: 'Rp 6.500', weight: '2 kg', seller: 'Mr. Budi'),
    MarketplaceItem(id: '3', title: 'Used Cardboard', image: 'lib/assets/images/kardus1.jpeg', material: 'Paper', price: 'Rp 3.000', weight: '5 kg', seller: 'Sejahtera Waste Bank'),
    MarketplaceItem(id: '4', title: 'Thick Cardboard', image: 'lib/assets/images/kardus2.jpg', material: 'Paper', price: 'Rp 3.500', weight: '4 kg', seller: 'Mrs. Sari'),
    MarketplaceItem(id: '5', title: 'Clean Cardboard', image: 'lib/assets/images/kardus3.jpeg', material: 'Paper', price: 'Rp 4.000', weight: '3 kg', seller: 'Mrs. Ani\'s Stall'),
    MarketplaceItem(id: '6', title: 'Aluminum Cans', image: 'lib/assets/images/kaleng1.jpg', material: 'Metal', price: 'Rp 15.000', weight: '1 kg', seller: 'Metal Collector'),
    MarketplaceItem(id: '7', title: 'Beverage Cans', image: 'lib/assets/images/kaleng2.jpeg', material: 'Cans', price: 'Rp 12.000', weight: '1 kg', seller: 'Mr. Ahmad'),
    MarketplaceItem(id: '8', title: 'Mixed Used Cans', image: 'lib/assets/images/kaleng3.jpeg', material: 'Cans', price: 'Rp 10.000', weight: '2 kg', seller: 'Green Waste Bank'),
    MarketplaceItem(id: '9', title: 'Used Office Paper', image: 'lib/assets/images/kertasbekas1.jpg', material: 'Paper', price: 'Rp 4.000', weight: '3 kg', seller: 'Parung Village Office'),
    MarketplaceItem(id: '10', title: 'Newspapers & Magazines', image: 'lib/assets/images/kertasbekas2.jpg', material: 'Paper', price: 'Rp 2.500', weight: '6 kg', seller: 'Mr. Dedi'),
  ];

  // Listings published from the scan flow (persisted on the device).
  List<MarketplaceItem> _userItems = [];

  List<MarketplaceItem> get _items => [..._userItems, ..._dummyItems];

  final List<String> _materials = [
    'All',
    'Plastic',
    'Cans',
    'Paper',
    'Metal',
    'Other'
  ];

  @override
  void initState() {
    super.initState();
    _loadUserItems();
  }

  Future<void> _loadUserItems() async {
    final items = await MarketplaceService.loadListings();
    if (!mounted) return;
    setState(() => _userItems = items);
  }

  Future<void> _deleteListing(MarketplaceItem item) async {
    await MarketplaceService.removeListing(item.id);
    if (!mounted) return;
    setState(() {
      _userItems.removeWhere((e) => e.id == item.id);
      _cart.remove(item.id);
    });
  }

  Widget _itemImage(MarketplaceItem item,
      {double? width, double? height, BoxFit fit = BoxFit.cover}) {
    final placeholder = Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: const Icon(Icons.image, color: Colors.grey),
    );
    if (item.imageBase64 != null) {
      try {
        return Image.memory(base64Decode(item.imageBase64!),
            width: width, height: height, fit: fit);
      } catch (_) {
        return placeholder;
      }
    }
    return Image.asset(item.image,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => placeholder);
  }

  void _toggleCart(MarketplaceItem item) {
    setState(() {
      if (!_cart.add(item.id)) _cart.remove(item.id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_cart.contains(item.id)
            ? '${item.title} added to cart'
            : '${item.title} removed from cart'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  int _priceValue(String price) =>
      int.tryParse(price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  String _formatRp(int v) {
    final s = v.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return 'Rp $buf';
  }

  void _openCart() {
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          final cartItems = _items.where((i) => _cart.contains(i.id)).toList();
          final total =
              cartItems.fold<int>(0, (sum, i) => sum + _priceValue(i.price));
          return Dialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480, maxHeight: 560),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text('Your Cart',
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(dialogContext),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (cartItems.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 40),
                        child: Center(child: Text('Your cart is empty')),
                      )
                    else
                      Flexible(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: cartItems.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (_, i) {
                            final item = cartItems[i];
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: _itemImage(item, width: 52, height: 52),
                              ),
                              title: Text(item.title,
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                              subtitle: Text('${item.seller} • ${item.weight}'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(item.price,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  IconButton(
                                    tooltip: 'Remove',
                                    icon: const Icon(Icons.delete_outline,
                                        size: 20),
                                    onPressed: () {
                                      setState(() => _cart.remove(item.id));
                                      setDialogState(() {});
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    const Divider(),
                    Row(
                      children: [
                        const Expanded(
                          child: Text('Total',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                        Text(_formatRp(total),
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: cartItems.isEmpty
                            ? null
                            : () {
                                setState(() => _cart.clear());
                                Navigator.pop(dialogContext);
                                ScaffoldMessenger.of(this.context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        'Order placed! The seller will contact you via chat.'),
                                  ),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text('Checkout'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _items.where((i) {
      final okMat = _selectedFilter == 'All' || i.material == _selectedFilter;
      final okQ = _query.isEmpty ||
          i.title.toLowerCase().contains(_query.toLowerCase()) ||
          i.seller.toLowerCase().contains(_query.toLowerCase());
      return okMat && okQ;
    }).toList();

    return Container(
      color: const Color(0xFFF4F7F5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Scrap Market',
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A4D2E)),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Cart',
                      onPressed: _openCart,
                      icon: Badge(
                        isLabelVisible: _cart.isNotEmpty,
                        label: Text('${_cart.length}'),
                        child: const Icon(Icons.shopping_cart_outlined),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'Search items or sellers...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _materials
                        .map((m) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(m),
                                selected: _selectedFilter == m,
                                onSelected: (_) =>
                                    setState(() => _selectedFilter = m),
                                selectedColor: AppColors.primaryGreen,
                                labelStyle: TextStyle(
                                  color: _selectedFilter == m
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                              ),
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('No items found'))
                : LayoutBuilder(
                    builder: (context, c) {
                      final cols = c.maxWidth >= 900
                          ? 4
                          : c.maxWidth >= 600
                              ? 3
                              : 2;
                      return GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          mainAxisExtent: 320,
                        ),
                        itemCount: items.length,
                        itemBuilder: (_, i) => _buildCard(items[i]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(MarketplaceItem item) {
    final inCart = _cart.contains(item.id);
    return Card(
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 130,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                _itemImage(item),
                if (item.isUserListing)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text('From scan',
                          style: TextStyle(color: Colors.white, fontSize: 11)),
                    ),
                  ),
                if (item.isUserListing)
                  Positioned(
                    top: 2,
                    right: 2,
                    child: IconButton(
                      tooltip: 'Delete listing',
                      visualDensity: VisualDensity.compact,
                      style: IconButton.styleFrom(
                          backgroundColor: Colors.white70),
                      icon: const Icon(Icons.delete_outline, size: 18),
                      onPressed: () => _deleteListing(item),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 2),
                Text('${item.material} • ${item.weight}',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                const SizedBox(height: 2),
                Text(item.seller,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                const SizedBox(height: 6),
                Text(item.price,
                    style: const TextStyle(
                        color: Color(0xFF1A9E4A),
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _toggleCart(item),
                icon: Icon(
                    inCart ? Icons.check : Icons.add_shopping_cart,
                    size: 18),
                label: Text(inCart ? 'In cart' : 'Buy'),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      inCart ? Colors.grey[300] : AppColors.primaryGreen,
                  foregroundColor: inCart ? Colors.black87 : Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
