import 'package:flutter/material.dart';
import '../app_styles.dart';
import 'post_detail_screen.dart';

class CommunityPost {
  final String id;
  final String userName;
  final String userAvatar;
  final String content;
  final String? imageUrl;
  final int likes;
  final int comments;
  final DateTime timestamp;
  final List<String> tags;

  CommunityPost({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.content,
    this.imageUrl,
    required this.likes,
    required this.comments,
    required this.timestamp,
    required this.tags,
  });
}

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({Key? key}) : super(key: key);

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  final TextEditingController _postController = TextEditingController();

  final List<CommunityPost> _posts = [
    CommunityPost(
      id: '1',
      userName: 'Sari Creative',
      userAvatar: 'SK',
      content:
          'Made a lovely bag from used detergent packaging! 🎒✨ Great for everyday shopping. Anyone want to try?',
      imageUrl: 'lib/assets/images/tasdeterjen.jpg',
      likes: 24,
      comments: 8,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      tags: ['#upcycling', '#creative', '#plastic'],
    ),
    CommunityPost(
      id: '2',
      userName: 'Budi Recycles',
      userAvatar: 'BD',
      content:
          'A planter from an old motorcycle tire, and it looks amazing! 🌱 My home garden is greener and cheaper now.',
      imageUrl: 'lib/assets/images/potbanbekas.jpg',
      likes: 18,
      comments: 5,
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      tags: ['#gardening', '#upcycling', '#rubber'],
    ),
    CommunityPost(
      id: '3',
      userName: 'Ani Eco Warrior',
      userAvatar: 'AE',
      content:
          'Tip: used plastic bottles can become hanging planters! Just cut, poke holes, and hang. Simple but effective! 💡',
      likes: 35,
      comments: 12,
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
      tags: ['#tips', '#plasticbottle', '#gardening'],
    ),
    CommunityPost(
      id: '4',
      userName: 'Dedi Crafts',
      userAvatar: 'DP',
      content:
          'A decorative lamp from a used wine bottle. So romantic for dinner! 🕯️✨ Who wants to order? 😄',
      imageUrl: 'lib/assets/images/lampubotolkaca.jpg',
      likes: 42,
      comments: 15,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      tags: ['#decorlamp', '#glassbottle', '#decor'],
    ),
    CommunityPost(
      id: '5',
      userName: 'Rina Zero Waste',
      userAvatar: 'RZ',
      content:
          'Challenge: 30 days without littering! Who\'s in? Let\'s protect the environment together! 🌍💚',
      likes: 67,
      comments: 23,
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      tags: ['#zerowaste', '#challenge', '#environment'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: AppColors.primaryGreen,
        elevation: 0,
        title: const Text(
          'TrashCash Community',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Post Input Section
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: AppColors.primaryGreen,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _postController,
                    decoration: InputDecoration(
                      hintText: 'Share your creative ideas...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.primaryGreen,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _addPost,
                  ),
                ),
              ],
            ),
          ),
          // Posts List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                final post = _posts[index];
                return _buildPostCard(post);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostCard(CommunityPost post) {
    return GestureDetector(
      onTap: () {
        // Navigate to post detail, especially for Dedi Pengrajin
        if (post.userName == 'Dedi Crafts') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PostDetailScreen(post: post),
            ),
          );
        } else {
          // For other posts, show a simple snackbar or do nothing
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Post by ${post.userName}')),
          );
        }
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Info
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.primaryGreen,
                    child: Text(
                      post.userAvatar,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.userName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          _formatTime(post.timestamp),
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Content
              Text(
                post.content,
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
              const SizedBox(height: 8),
              // Tags
              Wrap(
                spacing: 8,
                children: post.tags.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        color: AppColors.primaryGreen,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }).toList(),
              ),
              if (post.imageUrl != null) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    post.imageUrl!,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 200,
                        color: Colors.grey[200],
                        child: const Icon(Icons.image,
                            size: 50, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ],
              const SizedBox(height: 12),
              // Actions
              Row(
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.favorite_border, size: 20),
                    label: Text(post.likes.toString()),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  const SizedBox(width: 16),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.chat_bubble_outline, size: 20),
                    label: Text(post.comments.toString()),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  const SizedBox(width: 16),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.share, size: 20),
                    label: const Text('Share'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addPost() {
    if (_postController.text.trim().isNotEmpty) {
      setState(() {
        _posts.insert(
          0,
          CommunityPost(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            userName: 'Me',
            userAvatar: 'S',
            content: _postController.text.trim(),
            likes: 0,
            comments: 0,
            timestamp: DateTime.now(),
            tags: ['#new'],
          ),
        );
      });
      _postController.clear();
    }
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }

  @override
  void dispose() {
    _postController.dispose();
    super.dispose();
  }
}
