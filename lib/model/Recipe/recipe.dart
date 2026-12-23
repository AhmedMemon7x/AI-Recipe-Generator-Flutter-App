class Recipe {
  final String title;
  final String description;
  final String imageUrl;
  final double rating;
  final bool isChefChoice;

  Recipe({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.isChefChoice,
  });

  // factory Recipe.fromJson(Map<String, dynamic> json) {
  //   return Recipe(
  //     title: json['title'] ?? '',
  //     description: json['description'] ?? '',
  //     imageUrl: json['imageUrl'] ?? '',
  //     rating: (json['rating'] ?? 0).toDouble(),
  //     isChefChoice: json['isChefChoice'] ?? false,
  //   );
  // }
  //
  // Map<String, dynamic> toJson() {
  //   return {
  //     'title': title,
  //     'description': description,
  //     'imageUrl': imageUrl,
  //     'rating': rating,
  //     'isChefChoice': isChefChoice,
  //   };
  // }
}