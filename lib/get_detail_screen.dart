import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GetDataDetailScreen extends StatefulWidget {
  final int id;
  const GetDataDetailScreen({Key? key, required this.id}) : super(key: key);

  @override
  _GetDataDetailScreenState createState() => _GetDataDetailScreenState();
}

class _GetDataDetailScreenState extends State<GetDataDetailScreen> {
  Map? data;

  @override
  void initState() {
    super.initState();
    _fetchDetail();
  }

  Future<void> _fetchDetail() async {
    var url = "https://reqres.in/api/users/${widget.id}";
    var response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      setState(() {
        data = jsonDecode(response.body)['data'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail User")),
      body: data == null
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Image.network(data!['avatar']),
                  SizedBox(height: 20),
                  Text("${data!['first_name']} ${data!['last_name']}",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text(data!['email']),
                ],
              ),
            ),
    );
  }
}
