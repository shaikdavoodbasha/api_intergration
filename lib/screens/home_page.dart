import 'package:flutter/material.dart';
import 'package:hello/modals/post_model.dart';
import 'package:hello/services/api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Post>> posts;

  @override
  void initState() {
    super.initState();
    posts = ApiService.getPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API Practice")),
      body: FutureBuilder<List<Post>>(
        future: posts,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final post = snapshot.data![index];

                return ListTile(
                  title: Text(post.title),
                  subtitle: Text(post.body),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      await ApiService.deletePost(post.id);
                      setState(() {
                        posts = ApiService.getPosts();
                      });
                    },
                  ),
                );
              },
            );
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error loading data"));
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await ApiService.createPost(
              "Flutter API", "Learning GET POST PUT PATCH DELETE");

          setState(() {
            posts = ApiService.getPosts();
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
