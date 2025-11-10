import 'package:flutter/material.dart';

class StoryBar extends StatelessWidget {
  const StoryBar({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> stories = [
      {"name": "Your Story", "image": "assets/images/1.jpeg"},
      {"name": "nana", "image": "assets/images/2.jpeg"},
      {"name": "nini", "image": "assets/images/3.jpeg"},
      {"name": "nunu", "image": "assets/images/4.jpeg"},
      {"name": "nono", "image": "assets/images/5.jpeg"},
      {"name": "nino", "image": "assets/images/6.jpeg"},
      {"name": "noni", "image": "assets/images/7.jpeg"},
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: stories.map((story) {
            final bool isFirst = story["name"] == "Your Story";
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: !isFirst
                              ? const LinearGradient(
                                  colors: [
                                    Colors.red,
                                    Colors.orange,
                                    Colors.purple,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                )
                              : null,
                        ),
                        padding: const EdgeInsets.all(3),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          padding: const EdgeInsets.all(2),
                          child: CircleAvatar(
                            radius: 28,
                            backgroundImage: AssetImage(story["image"]!),
                          ),
                        ),
                      ),

                      // 🔹 Tambahkan ikon "+" hanya di story pertama
                      if (isFirst)
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(
                              Icons.add_circle,
                              color: Colors.blue,
                              size: 22,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    story["name"]!,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
