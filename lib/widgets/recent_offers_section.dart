import 'package:flutter/material.dart';

class RecentOffersSection extends StatelessWidget {
  const RecentOffersSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Latest Offers',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A4D2E),
                ),
              ),
              TextButton(
                onPressed: () {
                  // Navigate to all offers
                },
                child: const Text(
                  'See All',
                  style: TextStyle(
                    color: Color(0xFF2E8B57),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _sampleOffers.length,
            itemBuilder: (context, index) {
              final offer = _sampleOffers[index];
              return _OfferCard(offer: offer);
            },
          ),
        ),
      ],
    );
  }
}

class _OfferCard extends StatelessWidget {
  final Map<String, dynamic> offer;

  const _OfferCard({required this.offer});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          Container(
            height: 80,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: Image.asset(
                _getTrashImage(offer['type']),
                width: double.infinity,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[200],
                    child: Center(
                      child: Icon(
                        _getTrashIcon(offer['type']),
                        size: 40,
                        color: Colors.grey[400],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  offer['type'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A4D2E),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${offer['weight']} ${offer['unit']}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  offer['price'],
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2E8B57),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 12,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 2),
                    Expanded(
                      child: Text(
                        offer['location'],
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getTrashImage(String type) {
    switch (type.toLowerCase()) {
      case 'cardboard':
        return 'lib/assets/images/kardus2.jpg';
      case 'plastic bottles':
        return 'lib/assets/images/botolplastik2.jpg';
      case 'paper':
        return 'lib/assets/images/kertasbekas2.jpg';
      case 'cans':
        return 'lib/assets/images/kaleng1.jpg';
      default:
        return 'assets/placeholder.png';
    }
  }

  IconData _getTrashIcon(String type) {
    switch (type.toLowerCase()) {
      case 'cardboard':
        return Icons.inventory_2;
      case 'plastic bottles':
        return Icons.local_drink;
      case 'paper':
        return Icons.description;
      case 'cans':
        return Icons.local_cafe;
      default:
        return Icons.delete;
    }
  }
}

// Sample data
final List<Map<String, dynamic>> _sampleOffers = [
  {
    'type': 'Cardboard',
    'weight': 5,
    'unit': 'kg',
    'price': 'Negotiable',
    'location': 'Ciseeng',
  },
  {
    'type': 'Plastic Bottles',
    'weight': 2,
    'unit': 'sacks',
    'price': 'Rp 15.000',
    'location': 'Parung',
  },
  {
    'type': 'Paper',
    'weight': 3,
    'unit': 'kg',
    'price': 'Rp 8.000',
    'location': 'Bogor',
  },
  {
    'type': 'Cans',
    'weight': 1,
    'unit': 'kg',
    'price': 'Rp 12.000',
    'location': 'Depok',
  },
];
