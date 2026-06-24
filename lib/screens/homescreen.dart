import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqlite_project/screens/view_screen.dart';

import '../db/db_helper.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  TextEditingController email = TextEditingController();
  TextEditingController name = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sqlite Test App"),
      ),
      body: Column(
        children: [
          TextField(
            controller: name,
            decoration: InputDecoration(
              labelText: 'Name',
                hintText: 'Enter Name',
              border: OutlineInputBorder()
            ),
          ),
          TextField(
            controller: email,
            decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Enter Email',
                border: OutlineInputBorder(),

            ),
          ),
          ElevatedButton(onPressed: ()async {
            final result = await DBHelper().insertdata(
              name.text,
              email.text,
            );

            if (result == -1) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Already Exists!"),
                  backgroundColor: Colors.orange,
                ),
              );
            } else if (result > 0) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Data Successfully Inserted"),
                  backgroundColor: Colors.green,
                ),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Insert Failed"),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
            child: const Text("Enter Data"),
          ),
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> ViewScreen()));
          }, child: Text('VIEW DATA'))
        ],
      ),
    );
  }
}
