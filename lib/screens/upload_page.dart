import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UploadPage extends StatelessWidget {
  final caption = TextEditingController();

  Future<void> upload() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);

    if (file == null) return;

    final ref = FirebaseStorage.instance.ref().child(
      "posts/${DateTime.now().millisecondsSinceEpoch}.jpg",
    );

    await ref.putFile(File(file.path));
    final url = await ref.getDownloadURL();

    FirebaseFirestore.instance.collection("posts").add({
      "image": url,
      "caption": caption.text,
      "user": FirebaseAuth.instance.currentUser!.email,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Upload")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: caption,
              decoration: InputDecoration(labelText: "Caption"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: upload, child: Text("Upload Image")),
          ],
        ),
      ),
    );
  }
}
