import 'package:flutter/material.dart';

void main() {
  runApp(const silverswidgeteg(
  ));
}

class silverswidgeteg extends StatelessWidget {
  const silverswidgeteg({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: SafeArea (
        child: Scaffold(
         body: CustomScrollView(
            slivers: <Widget>[
              SliverAppBar(
                pinned: true,
                floating: true,
                snap: true,
                expandedHeight: 300.0,


                flexibleSpace: FlexibleSpaceBar(
                    title:  Text('Feel The Nature'),
                    background: Image.asset('assets/Images/3 (1).jpg',
                        fit:BoxFit.fill)


                ),
              ),
              SliverList(delegate:SliverChildBuilderDelegate(
                    (context, index) {
                  return ListTile(
                    title: Text('Hello welcome to Silvers demo',
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold),
                    ),


                  );
                },

              ),
              ),
            ]
        ),
      ),
    ),
    );




  }

}