import 'package:equatable/equatable.dart';

class ItemModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime createdAt;

  const ItemModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.createdAt,
  });

  ItemModel copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    DateTime? createdAt,
  }) {
    return ItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory ItemModel.fromMap(Map<String, dynamic> map) {
    return ItemModel(
      id: (map['id'] ?? map['uuid'] ?? map['productId'] ?? '').toString(),
      title: map['title']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      imageUrl: (map['thumbnail'] ?? map['image'] ?? '').toString(),
      createdAt: DateTime.tryParse(map['createdAt']?.toString() ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image': imageUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [id, title, description, imageUrl, createdAt];
}


