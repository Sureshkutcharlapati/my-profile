import 'package:flutter/material.dart';

List<String>pictures=["assets/Images/1 (1).jpg","assets/Images/1 (1).webp",
  "assets/Images/1 (2).jpg","assets/Images/1 (2).webp","assets/Images/1 (3).jpg",
  "assets/Images/1 (3).webp","assets/Images/1 (4).jpg","assets/Images/1 (4).webp",
  "assets/Images/1 (5).jpg","assets/Images/1 (6).webp","assets/Images/2 (1).jpg",
  "assets/Images/2 (1).webp","assets/Images/2 (2).jpg","assets/Images/2 (3).jpg",
  "assets/Images/2 (4).jpg","assets/Images/2 (5).jpg","assets/Images/2 (6).jpg",
  "assets/Images/2 (7).jpg"];

class Home  extends StatelessWidget{
  const Home({super.key});
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PHOTO GALLERY'),
        centerTitle: true,
      ),
      body: GridView.builder(
          itemCount: 18,
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,crossAxisSpacing:6,mainAxisSpacing: 3),
          itemBuilder: (context,index){
            return
              Container(
                decoration: BoxDecoration(
                    color: Colors.lightGreen,
                    image:DecorationImage(
                        image: AssetImage(pictures[index]),
                        fit: BoxFit.cover
                    )),
              );



          }
      ),
    );

  }



}