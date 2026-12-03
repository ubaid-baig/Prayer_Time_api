import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../model/post_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Post> myList = [];
  bool isLeading = false;

  getPost() async {
    isLeading = true;
    String api = "https://jsonplaceholder.typicode.com/posts";
    Uri url = Uri.parse(api);
    await Future.delayed(Duration(seconds: 2));

    isLeading = false;
    var response = await http.get(url);
    myList = postFromJson(response.body);
    setState(() {});
    // print(response.body);
  }

  @override
  void initState() {
    getPost();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white10,
      appBar: AppBar(
        // leading: IconButton(onPressed: getPost, icon: Icon(Icons.api_outlined)),
        backgroundColor: Colors.teal,
        title: Text("Posts"),
        centerTitle: true,
      ),
      body: isLeading ? Center(child: CircularProgressIndicator()) : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: myList.length,
              itemBuilder: (context, index) {
                return Container(
                  // height: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    border: BoxBorder.all(color: Colors.teal, width: 2.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text("${myList[index].title}", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
                      Divider(color: Colors.black,height: 10,indent: 10,endIndent: 10,thickness: 1,),
                      Text("${myList[index].body}", textAlign: TextAlign.center,),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
