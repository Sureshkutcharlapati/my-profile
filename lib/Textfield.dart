import 'package:flutter/material.dart';

void main() => runApp(const Text_filed());
bool hidepassword = true;


class Text_filed extends StatelessWidget {
  const Text_filed({super.key});


  @override
  Widget build(BuildContext context) {
    const appTitle = ('Text Form Field Login Page');
    return MaterialApp(
      title: appTitle,
      home:SafeArea(
        child:Scaffold(backgroundColor: Colors.redAccent,
          appBar: AppBar(backgroundColor: Colors.amber,
          title: const Text(appTitle),
        ),
         body: const MyCustomForm(),
      ),
    ),

    );
  }
}

class MyCustomForm extends StatelessWidget {
  const MyCustomForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(25),
           color: Colors.white),
           child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),

                hintText: 'Enter user mail id',
                prefixIcon: Icon(Icons.email_outlined,color: Colors.red),

             ),),

              ),
        ),


     Padding(
       padding: const EdgeInsets.all(8.0),
       child: Container(decoration: BoxDecoration(
         borderRadius: BorderRadius.circular(25),color: Colors.white),
            child: TextFormField(
              keyboardType: TextInputType.text,
              validator: (input)=>input!.length < 3
              ? 'password should be more then 3 '
               :null,
              obscureText: hidepassword,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter Password',

                prefixIcon: Icon(Icons.password_outlined,color:Colors.red),
                  suffixIcon: Icon(Icons.visibility_off),



              ),
            ),
          ),
     ),


    ]



    );
  }
}
