import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Posts extends StatelessWidget {


  final String name;
  const Posts({ required this.name});
  @override

  Widget build(BuildContext context) {
    return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      child: Icon(Icons.person,color: Colors.white,),
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black
                          
                      ),
                    ),
                    SizedBox(width: 19,),
                    Text(name,style: TextStyle(
                        color: Colors.white,
                        fontSize: 20
                    ),),
                  ],
                ),
               IconButton(onPressed: (){}, icon: Image.asset('assets/image/icons8-menu-vertical-30.png',color: Colors.white,))
              ],

            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Container(
             child: Image.network('https://picsum.photos/200?random=1',fit: BoxFit.cover,),
              height: 615,
              width: double.infinity,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 10, width: 20,),

          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 13.0),
                child: Row(

                  children: [
                    Icon(CupertinoIcons.heart,size: 30,color: Colors.white,),
                    SizedBox(width: 10,),
                    IconButton(onPressed: (){}, icon: Image.asset('assets/image/icons8-comment-25.png',height:34,color: Colors.white,)),
                    SizedBox(width: 10,),
                    IconButton(onPressed: (){}, icon: Image.asset('assets/image/icons8-paper-plane-64.png',height:30,color: Colors.white,))

                  ],
                ),
              ),


              Icon(CupertinoIcons.bookmark,size: 30,color: Colors.white,),


            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 13.0),
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Row(
                children: [
                  Text('Liked by',style: TextStyle(
                      color: Colors.white,
                   // fontWeight: FontWeight.bold
                  ),),
                  SizedBox(width: 6,),
                  Text('sanjo',style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold
                  ),),
                  Text(' and',style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                  ),),
                  SizedBox(width: 6,),
                  Text('others',style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                    ),
                  ),


                ],
              ),
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 13.0),
                child: Text(name,style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17

                ),),
              ),
              Text('  what did you think of this?',style: TextStyle(
                color: Colors.white,
                fontSize: 14
              ),)
            ],
          ),


          Row(mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 13,top: 8),
                child: Text('8 hour ago',style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13

                ),),
              ),
            ],
          )



        ],
      );




  }
}
