import 'dart:math';


import 'package:flutter/material.dart';

void main() {
  runApp(Apphome());
}

class Apphome extends StatefulWidget {
  const Apphome({super.key});
  @override
  State<Apphome> createState() => MyAppState();
}

class MyAppState extends State<Apphome> {
  List imagename = [
    "images/pic1.jpg",
    "images/pic2.jpg",
    "images/pic3.jpg",
    "images/pic4.jpg",
  ];
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: () {
            debugPrint("sacsseccful");
          },
        ),
        appBar: AppBar(
          backgroundColor: Colors.lightBlue,
          title: const Text(
            "Proudct stor",
            style: TextStyle(color: Colors.white),
          ),
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    child: ClipRRect(
                      child: Image.asset("images/pic1.jpg", fit: BoxFit.cover),
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  Expanded(
                    child: ListTile(
                      title: Text("abdalazez"),
                      subtitle: Text("abdalazezmajed29@gmail.com"),
                    ),
                  ),
                ],
              ),
              ListTile(
                title: Text("homepade"),
                leading: Icon(Icons.home),
                onTap: () {},
              ),
              ListTile(
                title: Text("Account"),
                leading: Icon(Icons.account_balance),
                onTap: () {},
              ),
              ListTile(
                title: Text("order"),
                leading: Icon(Icons.festival),
                onTap: () {},
              ),
              ListTile(
                title: Text("Abut us"),
                leading: Icon(Icons.help),
                onTap: () {},
              ),
              ListTile(
                title: Text("signout"),
                leading: Icon(Icons.exit_to_app_rounded),
                onTap: () {},
              ),
            ],
          ),
        ),
        body: Container(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Container(
                height: 300,
                child: PageView.builder(
                  itemCount: imagename.length,
                  itemBuilder: (context, i) {
                    return Image.asset(imagename[i], fit: BoxFit.cover);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
