class Post {
  final int id;
  final String title;
  final String body;

  Post({
    required this.id,
    required this.title,
    required this.body,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
// api data json -> post object
  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "body": body,
    };
  }
}
// post object -> json
