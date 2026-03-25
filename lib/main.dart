
import 'package:flutter/material.dart';

import 'package:my_profile/my_profile.dart';
import 'package:my_profile/post.dart';
import 'package:my_profile/update.dart';



import 'delete.dart';
import 'get.dart';



void main(){
  runApp(const Myprofile());

}
class Myprofile extends StatelessWidget {
  const Myprofile ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter screen',
        debugShowCheckedModeBanner: false,
        theme:ThemeData(
          primarySwatch: Colors.lightBlue,
        ),


        // home: DeleteData(title:' DeleteData'),
      // home: postData(),
      //home: UpdateData(title: 'UpdateData'),
      // home: postData(title: 'PostData',),
      //   home: GetData(title: 'Get method',)
         home: const MyProfileEg()
        // home: GetData(title: 'GET Call In Flutter'),
    );
  }
}

