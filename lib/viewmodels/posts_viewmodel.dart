import 'package:flutter/material.dart';

import 'package:flutter_application_1/core/firebase_service.dart';
import 'package:flutter_application_1/models/post_model.dart';
import 'package:flutter_application_1/core/shared_prefs/local_storage.dart';

class PostsViewModel extends ChangeNotifier {
  final FirebaseService service = FirebaseService();

  Stream<List<PostModel>> getPosts() {
    return service.getPostsStream();
  }

  Future<void> logout() async {
    await AppLocalStorage.clear();
  }
}
