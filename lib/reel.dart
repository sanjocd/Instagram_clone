import 'package:flutter/material.dart';

class Userreel extends StatefulWidget {
  const Userreel({super.key});

  @override
  State<Userreel> createState() => _UserreelState();
}

class _UserreelState extends State<Userreel> {
  @override
  Widget build(BuildContext context) {
    PageController controller = PageController(initialPage: 0);

    List<Widget> reel = [
      buildReelPage(context, Colors.black, 'Your reels '),
      buildReelPage(context, Colors.black54, 'Your reels '),
      buildReelPage(context, Colors.black, 'Your reels '),
      buildReelPage(context, Colors.black26, 'Your reels '),
      buildReelPage(context, Colors.black12, 'Your reels 5'),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0c1115),
      body: PageView(
        scrollDirection: Axis.vertical,
        controller: controller,
        children: reel,
      ),
    );
  }

  Widget buildReelPage(BuildContext context, Color color, String text) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: NetworkImage('https://picsum.photos/200?random='), fit: BoxFit.cover),
            color: color,
          ),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,

          child: Center(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 30),
            ),
          ),
        ),

        Positioned(
          right: 16,
          bottom: 60,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(Icons.favorite, color: Colors.white, size: 35),
              const Text('1.2k', style: TextStyle(color: Colors.white)),
              const SizedBox(height: 20),
              Icon(Icons.comment, color: Colors.white, size: 30),
              const Text('245', style: TextStyle(color: Colors.white)),
              const SizedBox(height: 20),
              Icon(Icons.share, color: Colors.white, size: 30),
            ],
          ),
        ),

        Positioned(
          left: 16,
          bottom: 30,
          child: const Text(
            'username Caption here',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
