class RecipeModel {
  final String title;
  final String description;
  final String imageUrl;
  final double rating;
  final bool isChefChoice;
  final String cookingTime;
  final String category;
  final List<String> tags;
  final List<IngredientModel> ingredients;
  final List<preparationGuideModel> preparationGuide;

  RecipeModel({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.isChefChoice,
    required this.cookingTime,
    required this.category,
    required this.tags,
    required this.ingredients,
    required this.preparationGuide,
  });



  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      isChefChoice: json['isChefChoice'] ?? false,
      cookingTime: json['cookingTime'] ?? '',
      category: json['category'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      ingredients: (json['ingredients'] as List<dynamic>?)
          ?.map((item) => IngredientModel.fromJson(item as Map<String, dynamic>))
          .toList() ?? [],
      preparationGuide: (json['preparationGuide'] as List<dynamic>?)
          ?.map((item) => preparationGuideModel.fromJson(item as Map<String, dynamic>))
          .toList() ?? [],
    );
  }

  // ✅ copyWith added here
  RecipeModel copyWith({
    String? title,
    String? description,
    String? imageUrl,
    double? rating,
    bool? isChefChoice,
    String? cookingTime,
    String? category,
    List<String>? tags,
    List<IngredientModel>? ingredients,
    List<preparationGuideModel>? preparationGuide,
  }) {
    return RecipeModel(
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      isChefChoice: isChefChoice ?? this.isChefChoice,
      cookingTime: cookingTime ?? this.cookingTime,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      preparationGuide: preparationGuide ?? this.preparationGuide,
      ingredients: ingredients ?? this.ingredients,
    );
  }

  Map<String, dynamic> toJson() => {
    'title':            title,
    'description':      description,
    'imageUrl':         imageUrl,
    'rating':           rating,
    'isChefChoice':     isChefChoice,
    'cookingTime':      cookingTime,
    'category':         category,
    'tags':             tags,
    'ingredients':      ingredients.map((i) => i.toJson()).toList(),
    'preparationGuide': preparationGuide.map((s) => s.toJson()).toList(),
  };
}

class IngredientModel {
  final String name;
  final String quantity;

  IngredientModel({
    required this.name,
    required this.quantity,
  });

  factory IngredientModel.fromJson(Map<String, dynamic> json) {
    return IngredientModel(
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'name':     name,
    'quantity': quantity,
  };
}

class preparationGuideModel {
  final String title;
  final String description;

  preparationGuideModel({
    required this.title,
    required this.description,
  });

  factory preparationGuideModel.fromJson(Map<String, dynamic> json) {
    return preparationGuideModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'title':       title,
    'description': description,
  };
}