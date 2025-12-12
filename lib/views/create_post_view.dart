import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../viewmodels/create_post_viewmodel.dart';

class CreatePostView extends StatefulWidget {
  const CreatePostView({super.key});

  @override
  State<CreatePostView> createState() => _CreatePostViewState();
}

class _CreatePostViewState extends State<CreatePostView> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  XFile? selectedImage; // الصورة المختارة
  Uint8List? previewBytes; // bytes لعرض الصورة على الويب
  String? uploadedImageUrl; // رابط الصورة بعد الرفع

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<CreatePostViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Create Post")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // TITLE
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // CONTENT
            TextField(
              controller: contentController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: "Content",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // PICK IMAGE BUTTON
            ElevatedButton(
              onPressed: () async {
                final picker = ImagePicker();
                final img = await picker.pickImage(source: ImageSource.gallery);

                if (img != null) {
                  final bytes = await img.readAsBytes();

                  setState(() {
                    selectedImage = img;
                    previewBytes = bytes; // ضروري للويب
                  });
                }
              },
              child: const Text("Pick Image"),
            ),

            const SizedBox(height: 10),

            // PREVIEW IMAGE (WORKS ON WEB)
            if (previewBytes != null)
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Image.memory(previewBytes!, fit: BoxFit.cover),
              ),

            const SizedBox(height: 20),

            // SUBMIT BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () async {
                  if (isLoading) return;

                  setState(() => isLoading = true);

                  // إذا فيه صورة نرفعها
                  if (selectedImage != null) {
                    uploadedImageUrl = await uploadImageToSupabase(
                      selectedImage!,
                    );
                  }

                  // إنشاء البوست
                  await vm.createPost(
                    titleController.text.trim(),
                    contentController.text.trim(),
                    uploadedImageUrl,
                  );

                  setState(() => isLoading = false);

                  Navigator.pop(context);
                },
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Submit Post",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // رفع الصورة إلى Supabase
  Future<String?> uploadImageToSupabase(XFile file) async {
    try {
      final supabase = Supabase.instance.client;

      final fileBytes = await file.readAsBytes();
      final fileName = "${DateTime.now().millisecondsSinceEpoch}.jpg";

      final response = await supabase.storage
          .from("posts")
          .uploadBinary(fileName, fileBytes);

      if (response.isEmpty) return null;

      return supabase.storage.from("posts").getPublicUrl(fileName);
    } catch (e) {
      print("UPLOAD ERROR: $e");
      return null;
    }
  }
}
