import 'package:flutter/material.dart';
import 'package:instagram_clone/messages.dart';
import 'package:instagram_clone/posts.dart';
import 'circlestories.dart';


class Mainhomepage extends StatefulWidget {
  const Mainhomepage({super.key});



  @override
  State<Mainhomepage> createState() => _MainhomepageState();
}

class _MainhomepageState extends State<Mainhomepage> {
  List people = [ "You","Drake", "21savage", "kendrick", "eminem", "liltecca", "juiceworld", "macdemarco", "tvgirl", "kingvon", "takeoff"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0c1115),
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: Color(0xFF0c1115),
        title: Ink.image(
          width: 150,
          height: 150,
          image: AssetImage("assets/image/instalogo.png"),
        ),
        //centerTitle: true,
        actions: [
          // IconButton(onPressed: (){}, icon: Icon(Icons.add_box)),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite_border, color: Colors.white, size: 30),
          ),
          SizedBox(width: 5),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Usermessages()),
              );
            },
            icon: Image.asset(
              'assets/image/chat.png',
              width: 25,
              height: 25,
              color: Colors.white,
            ),
          ),
        ],
      ),

      body: CustomScrollView(
        slivers: [

          SliverToBoxAdapter(
            child: SizedBox(
              height: 140,
              child: ListView.builder(
                itemCount: people.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Circlestories(text: people[index]);
                },
              ),
            ),
          ),


          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                return Posts(name: people[index]);
              },
              childCount: people.length,
            ),
          ),
        ],
      ),
    );
  }
}
