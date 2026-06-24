import 'package:flutter/material.dart';
import 'package:sqlite_project/db/db_helper.dart';
import 'package:sqlite_project/screens/update_screen.dart';

class ViewScreen extends StatefulWidget {
  const ViewScreen({super.key});

  @override
  State<ViewScreen> createState() => _ViewScreenState();
}

class _ViewScreenState extends State<ViewScreen> {
  DBHelper dbHelper = DBHelper();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Database View Screen"),
      ),
      body: FutureBuilder<dynamic>(
          future: dbHelper.readdata(), builder: (context, snapshot){
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No Data Found"));
        }
     final data = snapshot.data!;
        return  ListView.builder(itemCount : data?.length,
            itemBuilder: (context, index){
           return InkWell(
               onTap: () {
                 final id = data[index]['Id'] ?? data[index]['id'];

                 if (id == null) return;

                 Navigator.push(
                   context,
                   MaterialPageRoute(
                     builder: (context) => UpdateScreen(
                       id: id,
                       name: data[index]['name'] ?? '',
                       email: data[index]['email'] ?? '',
                     ),
                   ),
                 );
               },
             child: Card(
               margin: const EdgeInsets.all(10),
               child: Padding(
                 padding: const EdgeInsets.all(12.0),
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text(
                       "ID: ${data[index]['Id']}",
                       style: const TextStyle(fontWeight: FontWeight.bold),
                     ),
                     const SizedBox(height: 5),
                     Text(
                       "Name: ${data[index]['name']}",
                       style: const TextStyle(fontSize: 16),
                     ),
                     const SizedBox(height: 5),
                     Text(
                       "Email: ${data[index]['email']}",
                       style: const TextStyle(fontSize: 16),
                     ),
                     IconButton(
                       onPressed: () async {
                         final delete = await DBHelper()
                             .deletedata(data[index]['Id']);

                         if (delete > 0) {
                           setState(() {});
                         }
                       },
                       icon: const Icon(Icons.delete_forever),
                     ),
                   ],
                 ),
               ),
             ),
           );

        } );
      }
      ),

    );
  }
}
