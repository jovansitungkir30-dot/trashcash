import 'package:flutter/material.dart';
import 'package:gunadarma_hackathon/models/community_post.dart';

class CommunityScreen extends StatelessWidget {
  CommunityScreen({super.key});

  final List<CommunityPost> _communityPosts = [
    CommunityPost(id: '1', user: 'Sari Creative', image: 'assets/placeholder.png', title: 'Made a bag from detergent packaging!', likes: 24, comments: 8, material: 'Plastic'),
    CommunityPost(id: '2', user: 'Budi Recycles', image: 'assets/placeholder.png', title: 'Planter made from an old motorcycle tire', likes: 18, comments: 5, material: 'Karet'),
  ];

  @override
  Widget build(BuildContext context) {
    // Kode dari _renderCommunityScreen()
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('👥 Creative Community', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          ..._communityPosts.map((post) => Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.person, color: Colors.white)),
                      const SizedBox(width: 12),
                      Text(post.user, style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(post.image, width: double.infinity, height: 192, fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 12),
                  Text(post.title, style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600)),
                  Row(
                    children: [
                      TextButton.icon(onPressed: () {}, icon: const Icon(Icons.favorite_border, size: 16), label: Text(post.likes.toString())),
                      TextButton.icon(onPressed: () {}, icon: const Icon(Icons.comment, size: 16), label: Text(post.comments.toString())),
                    ],
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}