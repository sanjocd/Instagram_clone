import 'package:flutter/material.dart';

class Usersearch extends StatefulWidget {
  const Usersearch({super.key});

  @override
  State<Usersearch> createState() => _UsersearchState();
}

class _UsersearchState extends State<Usersearch> {

  @override
  Widget build(BuildContext context) {


    return Scaffold(

      backgroundColor: Color(0xFF0c1115),
        body:Column(
          children: [
             SizedBox(height: 60,),
              TextField(
                decoration: InputDecoration(
                  fillColor: Color(0xFF25292e),
                  filled: true,
                  hintText: "Ask meta or search",
                  hintStyle: TextStyle(color: Colors.grey),
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 13, horizontal: 30),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

            GridView.builder(
              shrinkWrap: true,
              physics:
              const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4.0,
                mainAxisSpacing: 4.0,
              ),
              itemCount: 15,
              itemBuilder: (context, index) {
                return Image.network(
                  'https://picsum.photos/200?random=$index',
                  fit: BoxFit.cover,);
              },
            ),

                      ],

        )
    );
  }
}
