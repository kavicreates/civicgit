class Post {
  final String username;
  final String community;
  final String title;
  final String description;
  final String? imagePath;
  final String? videoPath;
  int likes;
  int comments;

  Post({
    required this.username,
    required this.community,
    required this.title,
    required this.description,
    this.imagePath,
    this.videoPath,
    this.likes = 0,
    this.comments = 0,
  });
}
