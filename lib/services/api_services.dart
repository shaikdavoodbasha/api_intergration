import 'dart:convert';
import 'package:hello/modals/post_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String url = "https://jsonplaceholder.typicode.com/posts";

  // GET
  static Future<List<Post>> getPosts() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load posts");
    }
  }

  // POST
  static Future<Post> createPost(String title, String body) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-type": "application/json"},
      body: jsonEncode({
        "title": title,
        "body": body,
      }),
    );

    return Post.fromJson(jsonDecode(response.body));
  }

  // PUT
  static Future<Post> updatePost(int id, String title, String body) async {
    final response = await http.put(
      Uri.parse("$url/$id"),
      headers: {"Content-type": "application/json"},
      body: jsonEncode({
        "title": title,
        "body": body,
      }),
    );

    return Post.fromJson(jsonDecode(response.body));
  }

  // PATCH
  static Future<Post> patchPost(int id, String title) async {
    final response = await http.patch(
      Uri.parse("$url/$id"),
      headers: {"Content-type": "application/json"},
      body: jsonEncode({
        "title": title,
      }),
    );

    return Post.fromJson(jsonDecode(response.body));
  }

  // DELETE
  static Future<void> deletePost(int id) async {
    await http.delete(Uri.parse("$url/$id"));
  }
}
