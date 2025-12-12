import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/firebase_service.dart';
import 'package:flutter_application_1/models/post_model.dart';
import 'package:flutter_application_1/core/shared_prefs/local_storage.dart';

class CreatePostViewModel extends ChangeNotifier {
  final FirebaseService service = FirebaseService();

  // استدعاء من شاشة إنشاء البوست
  Future<void> createPost(
    String title,
    String content,
    String? imageUrl, // رابط الصورة (ممكن يكون null)
  ) async {
    // نجيب الإيميل المخزَّن في SharedPreferences
    final String? email = AppLocalStorage.getEmail();

    // نكوّن الموديل
    final post = PostModel(
      title: title,
      content: content,
      email: email ?? "",
      createdAt: DateTime.now(),
      imageUrl: imageUrl, // نحفظ رابط الصورة هنا
    );

    // نرسل البوست إلى FirebaseService
    await service.addPost(post);
  }
}
