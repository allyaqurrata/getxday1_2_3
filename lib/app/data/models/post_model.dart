class Post {
  final int UserId;
  final int id;
  final String title;
  final String body;

  Post ({
    required this.UserId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      UserId: json['userId'] ?? 0,
      id: json['id'] ?? 0, 
      title: json['title'] ?? '',
       body: json['body'] ?? ''
       );
  }
}