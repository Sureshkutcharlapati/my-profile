import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;



class GetData extends StatefulWidget {
  GetData({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  _GetDataState createState() => _GetDataState();
}

class _GetDataState extends State<GetData> {
  List<dynamic> _data = [];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final response =
      await http.get(Uri.parse("https://reqres.in/api/users?page=2"));

      if (response.statusCode == 200) {
        setState(() {
          _data = jsonDecode(response.body);
        });
      } else {
        throw Exception('error');
      }
    } catch (error) {
      print(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text(widget.title),backgroundColor: Colors.amberAccent,
          ),
          body: Container(decoration: BoxDecoration(color: Colors.lightBlueAccent),
            child: SingleChildScrollView(
              child: DataTable(
                  columns: const [
                    DataColumn(
                        label: Text(
                          "id",
                          style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),
                        )),
                    DataColumn(
                        label: Text(
                          "email",
                          style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),
                        )),
                    DataColumn(
                        label: Text(
                          "first_name",
                          style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),
                        )),
                    DataColumn(
                        label: Text(
                          "last_name",
                          style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),
                        )),
                    DataColumn(
                        label: Text(
                          "avatar",
                          style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),
                        )),
                  ],
                  rows: _data.map((data) {
                    return DataRow(cells: [
                      DataCell(Text(
                        data["first_name"].toString(),
                        style: TextStyle(fontSize: 17),
                      )),
                      DataCell(Text(
                        data["last_name"].toString(),
                        style: TextStyle(fontSize: 17),
                      )),
                      DataCell(Text(
                        data["avatar"].toString(),
                        style: TextStyle(fontSize: 17),
                      )),
                    ]);
                  }).toList()),
            ),
          ),
        ));
  }
}
