import 'package:flutter/material.dart';
import 'package:instagram_clone/circlestories.dart';
import 'package:instagram_clone/mainhomepage.dart';

class Usermessages extends StatefulWidget {
  const Usermessages({super.key});

  @override
  State<Usermessages> createState() => _UsermessagesState();
}

class _UsermessagesState extends State<Usermessages> {
  List people = [
    "You",
    "Drake",
    "21savage",
    "kendrick",
    "eminem",
    "liltecca",
    "juiceworld",
    "macdemarco",
    "tvgirl",
    "kingvon",
    "takeoff"
  ];

  Widget message({
    required String username,
    Widget? leadingAvatar,
    IconData trailingIcon = Icons.camera_alt_outlined,
  }) {
    return ListTile(
      leading: leadingAvatar ?? CircleAvatar(),
      title: Text(
        username,
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
        ),
      ),
      trailing: Icon(
        trailingIcon,
        color: Colors.white,
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0c1115),
      appBar: AppBar(
        backgroundColor: Color(0xFF0c1115),
        leading: IconButton(
          onPressed: () {},
          icon: TextButton(onPressed: () {

            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, color: Colors.white, size: 30)),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.add_box, color: Colors.white, size: 30),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.white, size: 30),
          ),
        ],
        title: Text(
          "Username",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search field
            TextField(
              decoration: InputDecoration(
                fillColor: Color(0xFF25292e),
                filled: true,
                hintText: "Ask meta or search",
                hintStyle: TextStyle(color: Colors.grey),
                contentPadding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: 16),

            // Stories
            SizedBox(
              height: 140,
              child: ListView.builder(
                itemCount: people.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Circlestories(text: people[index]);
                },
              ),
            ),

            SizedBox(height: 16),

            // Example TextButton
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 100,
                      height: 30,
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('primary'),
                        style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Color(0xFF0c1115),
                            side: BorderSide(
                              color: Colors.white,
                              width: 0.2,
                            )
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 106,
                      height: 30,
                      child: ElevatedButton(

                        onPressed: () {},


                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Color(0xFF0c1115),
                           side: BorderSide(
                             color: Colors.white,
                             width: 0.2,
                           )
                         ),

                        child: Text('Request'),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 100,
                      height: 30,
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('General'),
                        style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Color(0xFF0c1115),
                            side: BorderSide(
                              color: Colors.white,
                              width: 0.2,
                            )
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

           Padding(
             padding: const EdgeInsets.all(8.0),
             child: message(username: 'Drake',),
           ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: message(username: 'Drake',),
            ),


          ],

        ),
      ),
    );
  }
}
