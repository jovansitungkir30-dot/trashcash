class CommunityPost {
  final String id;
  final String user;
  final String image;
  final String title;
  final int likes;
  final int comments;
  final String material;

  CommunityPost({
    required this.id,
    required this.user,
    required this.image,
    required this.title,
    required this.likes,
    required this.comments,
    required this.material,
  });
}