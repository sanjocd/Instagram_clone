import 'package:flutter/material.dart';
import 'mainhomepage.dart';
import 'search.dart';
import 'post.dart';
import 'reel.dart';
import 'account.dart';

class Bottomnavi extends StatefulWidget {
  const Bottomnavi({super.key});

  @override
  State<Bottomnavi> createState() => _BottomnaviState();
}

class _BottomnaviState extends State<Bottomnavi> {
  int selected = 0;

  final List<Widget> pages = [
    Mainhomepage(),
    Usersearch(),
    Userpost(),
    Userreel(),
    Useraccount(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selected],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        currentIndex: selected,
        onTap: (value) {
          setState(() {
            selected = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icons8-home-48.png',
              height: 30,
              width: 50,
              color: Colors.white,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icons8-search-50.png',
              height: 30,
              width: 50,
              color: Colors.white,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icons8-add-new-50.png',
              height: 30,
              width: 50,
              color: Colors.white,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/image/icons8-instagram-reels-50.png',
              height: 30,
              width: 50,
              color: Colors.white,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.white, size: 30),
            label: '',
          ),
        ],
      ),
    );
  }
}
