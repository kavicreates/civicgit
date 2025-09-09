import 'package:flutter/material.dart';
import 'dart:io';

class PostCard extends StatelessWidget {
  final String username;
  final String community;
  final String title;
  final String description;
  final String? imagePath;
  final int likes;
  final int comments;

  const PostCard({
    super.key,
    required this.username,
    required this.community,
    required this.title,
    required this.description,
    this.imagePath,
    this.likes = 0,
    this.comments = 0,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black54, offset: Offset(2, 2), blurRadius: 5),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            // Optional: open full post view
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Community + Username
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "r/$community • Posted by $username",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    Icon(Icons.more_vert, color: Colors.grey, size: 16),
                  ],
                ),
                const SizedBox(height: 8),

                // Title
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),

                // Description
                Text(
                  description,
                  style: const TextStyle(fontSize: 14),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),

                // Image preview
                if (imagePath != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(imagePath!),
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                const SizedBox(height: 6),
                // Likes & Comments row
                Row(
                  children: [
                    Icon(
                      Icons.thumb_up_alt_outlined,
                      size: 18,
                      color: Colors.orangeAccent,
                    ),
                    const SizedBox(width: 4),
                    Text("$likes"),
                    const SizedBox(width: 16),
                    Icon(
                      Icons.comment_outlined,
                      size: 18,
                      color: Colors.lightBlueAccent,
                    ),
                    const SizedBox(width: 4),
                    Text("$comments"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
