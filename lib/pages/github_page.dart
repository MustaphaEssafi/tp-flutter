import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../data/network/rest_github.dart';
import '../data/models/github.dart';

class GithubUsersPage extends StatefulWidget {
  const GithubUsersPage({super.key});

  @override
  State<GithubUsersPage> createState() => _GithubUsersPageState();
}

class _GithubUsersPageState extends State<GithubUsersPage> {
  late final RestGithub api;
  late Future<List<Github>> futureUsers;

  @override
  void initState() {
    super.initState();
    api = RestGithub(Dio());
    futureUsers = api.getUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GitHub Users')),
      body: FutureBuilder<List<Github>>(
        future: futureUsers,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No users found'));
          } else {
            final users = snapshot.data!;
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(user.avatar_url ?? ''),
                    ),
                    title: Text(user.login ?? 'Unknown'),
                    subtitle: Text('ID: ${user.id}'),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text(user.login ?? ''),
                          content: Text(user.html_url ?? ''),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Close'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
