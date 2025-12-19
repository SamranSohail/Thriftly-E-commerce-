import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  String? id;
  final String title;
  final String description;
  final String price;
  final String category;
  final String imageUrl;
  final DateTime createdAt;

  Product({
    this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'price': price,
      'category': category,
      'imageUrl': imageUrl,
      'createdAt': createdAt,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map, String id) {
    return Product(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      price: map['price'] ?? '',
      category: map['category'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      createdAt: () {
        final val = map['createdAt'];
        if (val == null) return DateTime.now();
        if (val is String) return DateTime.tryParse(val) ?? DateTime.now();
        if (val is DateTime) return val;
        if (val is Timestamp) return val.toDate();
        return DateTime.now();
      }(),
    );
  }
}
