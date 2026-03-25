
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DeleteData extends StatefulWidget {
  DeleteData({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  _DeleteDataState createState() => _DeleteDataState();
}

class _DeleteDataState extends State<DeleteData> {
  List<dynamic> _data = [];

  @override
  void initState() {
    super.initState();
    _deleteData();
  }

  Future<void> _deleteData() async {
    try {
      final response = await http.delete(
        Uri.parse("https://reqres.in/api/users/2"), // Adjust the URL and user ID as needed
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode == 204) { // Assuming 204 status code for successful delete
        setState(() {
          _data = []; // Clear data after deletion
        });
      } else {
        throw Exception('Failed to delete data');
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
          child: Center(
            child: Text(
              'Data Deleted',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: DeleteData(title: 'Delete Data '),
  ));
}
