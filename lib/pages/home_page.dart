import 'package:flutter/material.dart';
import '../widgets/story_bar.dart';
import '../widgets/post_item.dart';
import '../widgets/bottom_navbar.dart';
import '../widgets/appbar_title.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AppBarTitle(),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            StoryBar(),
            // Divider(height: 1, color: Colors.grey), //dihapus supaya tanpa garis

            PostItem(
              username: 'nana',
              profileImage: 'assets/images/2.jpeg',
              postImage: 'assets/images/bakso.jpeg',
              caption: 'Best food 🍜🔥',
              likedBy: 'nini',
            ),
            PostItem(
              username: 'nini',
              profileImage: 'assets/images/3.jpeg',
              postImage: 'assets/images/ketoprak.jpeg',
              caption: 'Ketoprak enak banget 😋',
              likedBy: 'nunu',
            ),
            PostItem(
              username: 'nunu',
              profileImage: 'assets/images/4.jpeg',
              postImage: 'assets/images/mieayam.jpeg',
              caption: 'Laper? Mie Ayam Ajaa 🍜',
              likedBy: 'nana',
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}
