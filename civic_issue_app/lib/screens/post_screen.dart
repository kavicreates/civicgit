import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../data/post_data.dart';
import '../data/post_model.dart';
import 'dart:io';

class PostScreen extends StatefulWidget {
  @override
  _PostScreenState createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String? _imagePath;
  String? _videoPath;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _imagePath = pickedFile.path;
      });
    }
  }

  Future<void> _pickVideo() async {
    final XFile? pickedFile = await _picker.pickVideo(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _videoPath = pickedFile.path;
      });
    }
  }

  void _submitPost() {
    if (_titleController.text.isEmpty || _descController.text.isEmpty) return;

    final newPost = Post(
      username: "Kailash", // Hardcoded sample username
      community: "Anna Nagar",
      title: _titleController.text,
      description: _descController.text,
      imagePath: _imagePath,
      videoPath: _videoPath,
    );

    setState(() {
      posts.insert(0, newPost); // Add to top
      _titleController.clear();
      _descController.clear();
      _imagePath = null;
      _videoPath = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Post submitted successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Post Issue")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: "Enter issue title",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _descController,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: "Enter description",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: _pickImage,
                    icon: const Icon(Icons.image),
                    label: const Text("Image"),
                  ),
                  ElevatedButton.icon(
                    onPressed: _pickVideo,
                    icon: const Icon(Icons.videocam),
                    label: const Text("Video"),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submitPost,
                child: const Text("Submit"),
              ),
              const SizedBox(height: 16),
              if (_imagePath != null)
                Image.file(File(_imagePath!), height: 150),
              if (_videoPath != null)
                Text("Video selected: " + _videoPath!.split('/').last),
            ],
          ),
        ),
      ),
    );
  }
}
