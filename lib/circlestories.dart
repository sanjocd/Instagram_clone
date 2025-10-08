import 'package:flutter/material.dart';

class Circlestories extends StatefulWidget {
  final String text;

  const Circlestories({super.key, required this.text});

  @override
  State<Circlestories> createState() => _CirclestoriesState();
}

class _CirclestoriesState extends State<Circlestories> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          Container(
            height: 80,
            width: 80,

            decoration: const BoxDecoration(
              image: DecorationImage(image: NetworkImage('https://picsum.photos/200?random=')),

              shape: BoxShape.circle,
              color: Colors.black,
              border: Border.fromBorderSide(
                BorderSide(
                  color: Colors.green,
                  width: 2,
                ),
              ),

            ),

          ),
          SizedBox(height: 10,),
          Text(widget.text, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
