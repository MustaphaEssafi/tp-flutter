import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:untitled1/data/models/post.dart';
import 'package:untitled1/data/network/rest_client.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  late Future<List<Post>> posts;
  late RestClient api;

  @override
  void initState() {
    super.initState();
    api = RestClient(Dio());
    _fetchPosts();
  }

  void _fetchPosts() {
    posts = api.getPosts().catchError((error) {
      print("Error fetching posts: $error");
      return <Post>[]; // fallback empty list
    });
  }

  Future<void> _refresh() async {
    setState(() {
      _fetchPosts();
    });
    await posts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("List Post")),
      body: FutureBuilder<List<Post>>(
        future: posts,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snap.hasError) {
            return Center(child: Text("Error: ${snap.error}"));
          }

          final postsData = snap.data ?? [];

          if (postsData.isEmpty) {
            return const Center(child: Text("Aucun post"));
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.separated(
              itemCount: postsData.length,
              itemBuilder: (_, index) {
                final p = postsData[index];
                return ListTile(
                  title: Text(p.title),
                  subtitle: Text(
                    p.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              },
              separatorBuilder: (_, __) => const Divider(height: 0),
            ),
          );
        },
      ),
    );
  }
}
