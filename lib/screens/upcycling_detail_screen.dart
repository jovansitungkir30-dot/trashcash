import 'package:flutter/material.dart';
import '../app_styles.dart';

class UpcyclingDetail {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String difficulty; // 'Easy', 'Medium', 'Hard'
  final String duration; // '30 min', '1 hour', dll
  final List<String> materials;
  final List<String> tools;
  final List<String> steps;
  final String estimatedPrice;
  final String category;

  UpcyclingDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.difficulty,
    required this.duration,
    required this.materials,
    required this.tools,
    required this.steps,
    required this.estimatedPrice,
    required this.category,
  });
}

class UpcyclingDetailScreen extends StatefulWidget {
  final UpcyclingDetail upcyclingDetail;

  const UpcyclingDetailScreen({
    Key? key,
    required this.upcyclingDetail,
  }) : super(key: key);

  @override
  State<UpcyclingDetailScreen> createState() => _UpcyclingDetailScreenState();
}

class _UpcyclingDetailScreenState extends State<UpcyclingDetailScreen> {
  bool _isFavorited = false;

  @override
  Widget build(BuildContext context) {
    final detail = widget.upcyclingDetail;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 300,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.primaryGreen,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _isFavorited ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorited ? Colors.red : Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    _isFavorited = !_isFavorited;
                  });
                },
              ),
              IconButton(
                icon: const Icon(Icons.share, color: Colors.white),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                detail.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[200],
                    child:
                        const Icon(Icons.image, size: 100, color: Colors.grey),
                  );
                },
              ),
            ),
          ),
          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Info
                  Text(
                    detail.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildInfoChip(Icons.access_time, detail.duration),
                      const SizedBox(width: 8),
                      _buildInfoChip(Icons.bar_chart, detail.difficulty),
                      const SizedBox(width: 8),
                      _buildInfoChip(Icons.attach_money, detail.estimatedPrice),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    detail.description,
                    style: const TextStyle(fontSize: 14, height: 1.6),
                  ),
                  const SizedBox(height: 24),
                  // Materials
                  const Text(
                    'Materials Needed',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...detail.materials
                      .map((material) => _buildListItem(material)),
                  const SizedBox(height: 24),
                  // Tools
                  const Text(
                    'Tools Needed',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...detail.tools.map((tool) => _buildListItem(tool)),
                  const SizedBox(height: 24),
                  // Steps
                  const Text(
                    'Steps',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...detail.steps.asMap().entries.map((entry) {
                    final index = entry.key;
                    final step = entry.value;
                    return _buildStepItem(index + 1, step);
                  }),
                  const SizedBox(height: 32),
                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Tutorial started!'),
                                backgroundColor: AppColors.primaryGreen,
                              ),
                            );
                          },
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Start Tutorial'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Saved to collection!'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.bookmark_border),
                          label: const Text('Save'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primaryGreen,
                            side:
                                const BorderSide(color: AppColors.primaryGreen),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.primaryGreen),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              color: AppColors.primaryGreen,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.primaryGreen,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem(int stepNumber, String stepText) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: AppColors.primaryGreen,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                stepNumber.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Text(
                stepText,
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Sample data for demo
final sampleUpcyclingDetails = [
  UpcyclingDetail(
    id: '1',
    title: 'Shopping Bag from Plastic Bottles',
    description:
        'Turn used plastic bottles into a strong, durable shopping bag. Perfect for reducing plastic bag use and adding value to household waste.',
    imageUrl: 'lib/assets/images/upcycling1.jpg',
    difficulty: 'Easy',
    duration: '45 min',
    estimatedPrice: 'Rp 5.000',
    category: 'Fashion',
    materials: [
      '5-6 used plastic bottles (1.5L size)',
      'Strong thread or nylon cord',
      'Scissors',
      'Ruler',
      'Marker for marking'
    ],
    tools: [
      'Sharp scissors',
      'Large needle',
      'Ruler',
      'Hole punch (optional)'
    ],
    steps: [
      'Wash all plastic bottles thoroughly and dry them.',
      'Cut off the top and bottom of each bottle, leaving the cylindrical middle.',
      'Cut each cylinder into strips 1 cm wide.',
      'Weave the strips into the base pattern of the bag.',
      'Make handles by weaving several longer strips.',
      'Attach the handles to both sides of the bag.',
      'Tidy the ends and make sure all the weaving is secure.',
      'Your bag is ready to use!'
    ],
  ),
  UpcyclingDetail(
    id: '2',
    title: 'Planter from a Used Tire',
    description:
        'Create a unique planter from a used motorcycle or car tire. It is very sturdy, weather-resistant, and gives your garden an industrial touch.',
    imageUrl: 'lib/assets/images/upcycling2.jpg',
    difficulty: 'Medium',
    duration: '2 hours',
    estimatedPrice: 'Rp 15.000',
    category: 'Gardening',
    materials: [
      '1 used tire (motorcycle or car)',
      'Anti-rust paint',
      'Primer',
      'Paintbrush',
      'Mulch plastic or geotextile',
      'Soil and fertilizer'
    ],
    tools: [
      'Wire brush',
      'Sandpaper',
      'Utility knife',
      'Paintbrush',
      'Gloves'
    ],
    steps: [
      'Clean the tire of dirt and oil with a wire brush.',
      'Sand the tire surface for better paint results.',
      'Apply primer to the whole tire surface.',
      'Once the primer is dry, paint the tire in your chosen color.',
      'Make drainage holes at the bottom of the tire.',
      'Line the inside with mulch plastic (with drainage holes).',
      'Fill with soil and fertilizer.',
      'Plant your chosen plant and water it adequately.'
    ],
  ),
];
