import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:untitled10/screens/update.dart';
import '../db/DbHelper.dart';
import '../mycolors.dart';

class ContactList extends StatefulWidget {
  const ContactList({super.key});

  @override
  State<ContactList> createState() => _ContactListState();
}

class _ContactListState extends State<ContactList> {
  final dbHelper = DbHelper.instance;
  List<Map<String, dynamic>> allCategoryData = [];

  @override
  void initState() {
    _query();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("Contacts")),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: allCategoryData.length,
                itemBuilder: (context, index) {
                  var item = allCategoryData[index];
                  Uint8List bytes = base64Decode(item['profile']);
                  return Container(
                    color: MyColors.orangeTile,
                    padding: EdgeInsets.zero,
                    margin: EdgeInsets.zero,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SizedBox(width: 20),

                            CircleAvatar(
                              child: Image.memory(bytes, fit: BoxFit.cover),
                              minRadius: 20,
                              maxRadius: 25,
                            ),
                            Text("${item['name']}"),
                            Text("${item['lname']}"),
                            Spacer(),
                            IconButton(
                              onPressed: () {
                                _delete(item['_id']);
                              },
                              icon: Icon(Icons.delete),
                              color: Colors.red,
                            ),
                            IconButton(onPressed: (){
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Update(contact: item),
                                ),
                              ).then((value) {
                                _query(); // Refresh after returning
                              });
                            }, icon: Icon(Icons.edit))
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _query() async {
    final allRows = await dbHelper.querycontact();
    print("Rowsall ${allRows.length}");
    allRows.forEach(print);
    allCategoryData = allRows;
    print(allCategoryData.length);
    setState(() {});
  }

  void _delete(item) async {
    final rowsDeleted = await dbHelper.deletedata(item);
    print('deleted $rowsDeleted row(s): row $item');
    _query();
  }
}
