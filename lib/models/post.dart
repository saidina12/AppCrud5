class Post {
  final int? id;
  final String titre;
  final String corps;
  final int userId;
  final String imageUrl;

  Post({
    this.id,
    required this.titre,
    required this.corps,
    this.userId = 1,
    this.imageUrl = '',
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    return Post(
      id: id,
      titre: json['title'] ?? '',
      corps: json['body'] ?? '',
      userId: json['userId'] ?? 1,
      imageUrl: json['imageUrl'] ?? 'https://picsum.photos/seed/${id ?? 1}/600/400',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': titre,
      'body': corps,
      'userId': userId,
      'imageUrl': imageUrl,
    };
  }

  Post copyWith({int? id, String? titre, String? corps, int? userId, String? imageUrl}) {
    return Post(
      id: id ?? this.id,
      titre: titre ?? this.titre,
      corps: corps ?? this.corps,
      userId: userId ?? this.userId,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
