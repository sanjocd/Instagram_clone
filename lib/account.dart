import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

class Useraccount extends StatefulWidget {
  const Useraccount({super.key});

  @override
  State<Useraccount> createState() => _UseraccountState();
}

class _UseraccountState extends State<Useraccount> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(


      backgroundColor: const Color(0xFF0c1115),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0c1115),
        title: const Text(
          'Username',
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
        actions: const [
          Icon(Icons.menu, color: Colors.white, size: 35),
          SizedBox(width: 20),
          Icon(CupertinoIcons.plus_app, color: Colors.white, size: 35),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                const Padding(
                  padding: EdgeInsets.all(18.0),
                  child: CircleAvatar(
                      child : Icon(Icons.person,size: 50,color: Colors.black,),radius: 45, backgroundColor: Colors.white),
                ),
                Column(
                  children: const [
                    SizedBox(height: 20),
                    Text(
                      'username',
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                    Text(
                      '0',
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                    Text(
                      'post',
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                  ],
                ),
                const SizedBox(width: 50),
                Column(
                  children: const [
                    SizedBox(height: 50),
                    Text(
                      '100',
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                    Text(
                      'followers',
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                  ],
                ),
                const SizedBox(width: 50),
                Column(
                  children: const [
                    SizedBox(height: 50),
                    Text(
                      '100',
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                    Text(
                      'following',
                      style: TextStyle(color: Colors.white, fontSize: 17),
                    ),
                  ],
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.only(right: 368.0),
              child: Text(
                'Liztomania \n'
                    'Add bio',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
            ),
            const SizedBox(height: 30),
            Container(
              width: 490,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFF25292e),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Align(
                alignment: AlignmentDirectional.topStart,
                child: Padding(
                  padding: EdgeInsets.all(18.0),
                  child: Column(
                    children: [
                      Text(
                        'Professional dashboard',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'New tools are available  ',
                        style: TextStyle(color: Colors.white38, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 28.0, bottom: 31),
                    child: TextButton(
                      onPressed: () {},
                      child: Container(
                        height: 40,
                        width: 200,
                        decoration: BoxDecoration(
                          color: const Color(0xFF25292e),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            'Edit profile',
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0, bottom: 31),
                  child: TextButton(
                    onPressed: () {},
                    child: Container(
                      height: 40,
                      width: 200,
                      decoration: BoxDecoration(
                        color: const Color(0xFF25292e),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: Text(
                          'Share profile',
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Column(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(left: 20.0),
                      child: CircleAvatar(
                        radius: 42,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: Color(0xFF25292e),
                          child: Icon(Icons.add, color: Colors.white, size: 30),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 22.0),
                      child: Text(
                        'Highlight',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(left: 20.0),
                      child: CircleAvatar(
                        radius: 42,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: Color(0xFF25292e),
                          child: Icon(Icons.add, color: Colors.white, size: 30),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 22.0),
                      child: Text(
                        'Highlight',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(left: 20.0),
                      child: CircleAvatar(
                        radius: 42,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: Color(0xFF25292e),
                          child: Icon(Icons.add, color: Colors.white, size: 30),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 22.0),
                      child: Text(
                        'Highlight',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            GridView.builder(
              shrinkWrap: true,
              physics:
              const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4.0,
                mainAxisSpacing: 4.0,
              ),
              itemCount: 21,
              itemBuilder: (context, index) {
                return Image.network(
                  'https://picsum.photos/200?random=$index',
                  fit: BoxFit.cover,);
              },
            ),
          ],
        ),
      ),
    );
  }
}
