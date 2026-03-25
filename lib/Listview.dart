import 'package:flutter/material.dart';


class ListVieweg extends StatelessWidget {
  const ListVieweg({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mobile Settings",style: TextStyle(fontSize: 30,fontWeight:FontWeight.bold),)),
      // backgroundColor: Colors.lightGreen,
      body:
      ListView(padding: const EdgeInsets.all(10.0),

          children: <Widget>[


            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: 90,
                height: 80,
                decoration: BoxDecoration(color: Colors.blue[100],borderRadius: BorderRadius.circular(24)),
                child: const ListTile(
                  // shape: CircleBorder(eccentricity: 1.0,),
                  leading: Icon(Icons.send_to_mobile_rounded,size: 38,color: Colors.blue),
                  title: Text('Personalise',style: TextStyle(fontSize: 50,fontWeight:FontWeight.bold)),
                ),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(color: Colors.blue[100],borderRadius: BorderRadius.circular(24)),
                child: const ListTile(
                  leading: Icon(Icons.gesture_outlined,size: 38,color: Colors.deepPurple),
                  title: Text('Gestures',style: TextStyle(fontSize: 50,fontWeight:FontWeight.bold)),
                ),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(color: Colors.blue[100],borderRadius: BorderRadius.circular(24)),
                child: const ListTile(
                  leading: Icon(Icons.security_sharp,size: 38,color: Colors.amber),
                  title: Text('Security',style: TextStyle(fontSize: 50,fontWeight:FontWeight.bold)),
                ),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(color: Colors.blue[100],borderRadius: BorderRadius.circular(24)),
                child: const ListTile(
                  leading: Icon(Icons.tips_and_updates_rounded,size: 38,color: Colors.green),
                  title: Text('Tips',style: TextStyle(fontSize: 50,fontWeight:FontWeight.bold)),
                ),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(color: Colors.blue[100],borderRadius: BorderRadius.circular(24)),
                child: const ListTile(
                  leading: Icon(Icons.mobile_friendly_outlined,size: 38,color: Colors.red),

                  title: Text('Display',style: TextStyle(fontSize: 50,fontWeight:FontWeight.bold)),
                ),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(color: Colors.blue[100],borderRadius: BorderRadius.circular(24)),
                child: const ListTile(
                  leading: Icon(Icons.play_circle_outline,size: 38,color: Colors.pink),
                  title: Text('Play',style: TextStyle(fontSize: 50,fontWeight:FontWeight.bold)),

                ),
              ),
            ),
            const Divider(),

          ]
      ),
    );
  }
}
