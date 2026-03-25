import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class postData extends StatefulWidget {
  postData({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  _postDataState createState() => _postDataState();
}

class _postDataState extends State<postData> {
  List<dynamic> _data = [];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final response = await http.post(
        Uri.parse("https://reqres.in/api/users"),
        body: jsonEncode(<String, dynamic>{"name": "John", "job": "Developer"}),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode == 201) { // Assuming 201 status code for successful POST request
        setState(() {
          _data = [jsonDecode(response.body)];
        });
      } else {
        throw Exception('Failed to load data');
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
          title: Text(widget.title),
          backgroundColor: Colors.amberAccent,
        ),
        body: Container(
          decoration: BoxDecoration(color: Colors.lightBlueAccent),
          child: SingleChildScrollView(
            child: DataTable(
              columns: const [
                DataColumn(
                  label: Text(
                    "Name",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    "Job",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    "ID",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
                DataColumn(
                  label: Text(
                    "Created At",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
              rows: _data.map((data) {
                return DataRow(cells: [
                  DataCell(Text(
                    data["name"].toString(),
                    style: TextStyle(fontSize: 17),
                  )),
                  DataCell(Text(
                    data["job"].toString(),
                    style: TextStyle(fontSize: 17),
                  )),
                  DataCell(Text(
                    data["id"].toString(),
                    style: TextStyle(fontSize: 17),
                  )),
                  DataCell(Text(
                    data["createdAt"].toString(),
                    style: TextStyle(fontSize: 17),
                  )),
                ]);
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: postData(title: 'POST Request Example'),
  ));
}
