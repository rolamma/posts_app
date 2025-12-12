import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/post_model.dart';

class FirebaseService {
  final postsCollection = FirebaseFirestore.instance.collection("posts");

  Future<void> addPost(PostModel post) async {
    try {
      await postsCollection.add(post.toMap());
      print("ADDED SUCCESSFULLY");
    } catch (e) {
      print("ERROR ADDING POST: $e");
    }
  }

  Stream<List<PostModel>> getPostsStream() {
    return postsCollection
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((snap) {
          return snap.docs.map((doc) {
            return PostModel.fromMap(doc.data() as Map<String, dynamic>);
          }).toList();
        });
  }
}
