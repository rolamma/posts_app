import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  final String title;
  final String content;
  final String email;
  final DateTime createdAt;
  final String? imageUrl; // ← NEW

  PostModel({
    required this.title,
    required this.content,
    required this.email,
    required this.createdAt,
    this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "content": content,
      "email": email,
      "createdAt": createdAt,
      "imageUrl": imageUrl, // NEW
    };
  }

  factory PostModel.fromMap(Map<String, dynamic> map) {
    return PostModel(
      title: map["title"],
      content: map["content"],
      email: map["email"],
      createdAt: (map["createdAt"] as Timestamp).toDate(),
      imageUrl: map["imageUrl"], // NEW
    );
  }
}
