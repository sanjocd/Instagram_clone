import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Userpost extends StatefulWidget {
  const Userpost({super.key});

  @override
  State<Userpost> createState() => _UserpostState();
}

class _UserpostState extends State<Userpost> {
  final Random random = Random();

  final List<String> imageUrls = [
    'https://picsum.photos/200?random=1',
    'https://picsum.photos/200?random=2',
    'https://picsum.photos/200?random=3',
    'https://picsum.photos/200?random=4',
    'https://picsum.photos/200?random=5',
    'https://picsum.photos/200?random=6',
    'https://picsum.photos/200?random=7',
    'https://picsum.photos/200?random=8',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0c1115),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Stack(
              children:[Container(
                width: double.infinity,
                height: 650,
                color: Colors.black,
                alignment: Alignment.center,
                child: const Text(
                  'Post something',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
                Positioned(
                  left: 30,
                  bottom: 34,
                  child: Row(
                    children: [
                      Text('Recents',style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                      ),),
                      SizedBox(width: 20,),
                      Icon(CupertinoIcons.arrow_down,color: Colors.white,),
                      SizedBox(width: 150,),
                      Text('Select Multiple',style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      ),)
                    ],
                  ),
                )
        ]
            ),


            GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 21,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                String imageUrl = imageUrls[random.nextInt(imageUrls.length)];

                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
