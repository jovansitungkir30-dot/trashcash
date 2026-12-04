class UpcyclingIdea {
  final String id;
  final String title;
  final String image;
  final String material;
  final String difficulty;
  final String? value;

  UpcyclingIdea({
    required this.id,
    required this.title,
    required this.image,
    required this.material,
    required this.difficulty,
    this.value,
  });
}