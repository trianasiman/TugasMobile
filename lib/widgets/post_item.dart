import 'package:flutter/material.dart';

class PostItem extends StatelessWidget {
  final String username;
  final String profileImage;
  final String postImage;
  final String caption;
  final String likedBy; // untuk nama yang menyukai

  const PostItem({
    super.key,
    required this.username,
    required this.profileImage,
    required this.postImage,
    required this.caption,
    required this.likedBy, 
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Header: foto profil & username
        ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(profileImage),
          ),
          title: Text(username,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          trailing: const Icon(Icons.more_vert),
        ),

        // 🔹 Gambar postingan
        Image.asset(postImage, fit: BoxFit.cover, width: double.infinity),

        // 🔹 Tombol interaksi
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: const [
              Icon(Icons.favorite_border, size: 28),
              SizedBox(width: 12),
              Icon(Icons.chat_bubble_outline, size: 28),
              SizedBox(width: 12),
              Icon(Icons.send, size: 28),
              Spacer(),
              Icon(Icons.bookmark_border, size: 28),
            ],
          ),
        ),

        // 🔹 Disukai oleh siapa
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black),
              children: [
                const TextSpan(text: 'Disukai oleh '),
                TextSpan(
                  text: likedBy,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const TextSpan(text: ' dan '),
                const TextSpan(
                  text: 'lainnya',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),

        // 🔹 Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black),
              children: [
                TextSpan(
                  text: '$username ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: caption),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
