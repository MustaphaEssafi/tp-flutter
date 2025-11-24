import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/github_page.dart';
import 'pages/users_page.dart';
import 'pages/posts_page.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'tp avec flutter',
      home: HomePage(),


    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Page Home ",style: TextStyle(color: Colors.red,fontWeight:FontWeight.w700 ),),
      ),
      drawer: Drawer(
        child: ListView(
          
          children: [
            UserAccountsDrawerHeader(

                accountName: Text("Mustapha"),
                accountEmail: Text("mustapha@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: NetworkImage("https://i.pinimg.com/736x/86/0b/eb/860beb5d69ff35373a9fd0d8c9cf2a63.jpg")
                ),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: (){
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePagea()),
                );},
            ),

            ListTile(
              leading: Icon(Icons.add),
              title: Text("Post"),
              onTap: (){
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PostsPage()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.add_link),
              title: Text("Github"),
              onTap: (){
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GithubUsersPage()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.supervised_user_circle_sharp),
              title: Text("Users"),
              onTap: (){
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UsersPage()),
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}

