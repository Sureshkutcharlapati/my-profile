import 'package:flutter/material.dart';
import 'package:my_profile/Listview.dart';
import 'package:my_profile/Textfield.dart';
import 'package:my_profile/silversdemo.dart';
import 'bottom navagation.dart';
import 'gridview.dart';


class MyProfileEg extends StatelessWidget {
  const MyProfileEg ({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Hello"),
          backgroundColor: Colors.blue[800],
        ),
        body: Container(color:Colors.blue[100],
          child: ListView(

            children:  const <Widget>[Column(

            ),
              SizedBox(),
           Padding(
             padding: EdgeInsets.all(30.0),
             child: ListTile(
               leading: CircleAvatar(backgroundImage: AssetImage('assets/Images/1 (1).webp'),
               backgroundColor: Colors.amberAccent,radius: 30,

              ),
                 title: Text('Pets',style: TextStyle(fontSize: 50),
                   )),

           ),
              SizedBox(),
              Padding(
                padding: EdgeInsets.all(30.0),

                child: ListTile(
                 leading: CircleAvatar(backgroundImage: AssetImage('assets/Images/1 (2).jpg',),
                   backgroundColor: Colors.amberAccent,radius: 30,),
                   title: Text('AI tech',style: TextStyle(fontSize: 50),

                  ),),
              ),
              SizedBox(),
              Padding(
                padding: EdgeInsets.all(30.0),
                child: ListTile(
                  leading: CircleAvatar(backgroundImage: AssetImage('assets/Images/1 (3).jpg',),
                    backgroundColor: Colors.amberAccent,radius: 30,),
                  title: Text('Scientific',style: TextStyle(fontSize: 50),
                  ),),
              ),
              SizedBox(),
              Padding(
                padding: EdgeInsets.all(30.0),
                child: ListTile(
                  leading: CircleAvatar(backgroundImage: AssetImage('assets/Images/1 (3).webp',),
                    backgroundColor: Colors.amberAccent,radius: 30),
                  title: Text('Flowers',style: TextStyle(fontSize: 50),
                  ),),

              ),
              SizedBox(),

              Padding(
                padding: EdgeInsets.all(30.0),
                child: ListTile(
                  leading: CircleAvatar(backgroundImage: AssetImage('assets/Images/1 (4).webp',),
                    backgroundColor: Colors.amberAccent,radius: 30,),
                  title: Text('Wallpaper',style: TextStyle(fontSize: 50),
                  ),),

              ),
            ],
          ),
        ),
        drawer: Drawer(
          child: ListView(
              children: [
                Container(
                  color: Colors.indigo,
                  child:
                  DrawerHeader( decoration: const BoxDecoration(color: Colors.greenAccent),

                   child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        child:
                        Image.asset("assets/Images/raj1.jpg", width:80, height:80 ,),),

                        Text(("Prudhvi Raju"),style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),selectionColor: Colors.indigoAccent,)
                    ],
                )),

                  ),
            ListTile(

              title:Text("Grid view",style: TextStyle(fontSize: 40,fontWeight:FontWeight.bold) ),
              leading: Icon(Icons.grid_view_sharp,size: 40,color: Colors.indigo),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => Home()
                  ));
              },


            ),
            ListTile(
              title:Text("Slivers",style: TextStyle(fontSize: 40,fontWeight:FontWeight.bold) ),
              leading: Icon(Icons.ad_units_rounded,size: 40,color: Colors.indigo),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => silverswidgeteg ()
                ));
              },
            ),
            ListTile(
              title:Text("Bottom Navigation",style: TextStyle(fontSize: 40,fontWeight:FontWeight.bold) ),
              leading: Icon(Icons.abc_outlined,size: 40,color: Colors.indigo),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => BottomNavigationBarExampleApp()
                ));
              },
            ),
            ListTile(
              title:Text("List view",style: TextStyle(fontSize: 40,fontWeight:FontWeight.bold) ),
              leading: Icon(Icons.view_column_outlined,size: 40,color: Colors.indigo),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => ListVieweg()
                ));
              },
            ),
                ListTile(
                  title:Text("Textfield",style: TextStyle(fontSize: 40,fontWeight:FontWeight.bold) ),
                  leading: Icon(Icons.text_fields,size: 40,color: Colors.indigo),
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Text_filed()
                    ));
                  },
                ),

      ]
    ),
    )
    ),
    );


  }
}



