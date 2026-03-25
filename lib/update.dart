import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UpdateData extends StatefulWidget {
  UpdateData({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  _UpdateDataState createState() => _UpdateDataState();
}

class _UpdateDataState extends State<UpdateData> {
  List<dynamic> _data = [];

  @override
  void initState() {
    super.initState();
    _updateData();
  }

  Future<void> _updateData() async {
    try {
      final response = await http.put(
        Uri.parse("https://reqres.in/api/users/2"), // Adjust the URL and user ID as needed
        body: jsonEncode(<String, dynamic>{"name": "Raju", "job": "Engineer"}),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode == 200) { // Assuming 200 status code for successful update
        setState(() {
          _data = [jsonDecode(response.body)];
        });
      } else {
        throw Exception('Failed to update data');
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
                    "Updated At",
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
                    data["updatedAt"].toString(),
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
    home: UpdateData(title: 'Update Data Example'),
  ));
}
