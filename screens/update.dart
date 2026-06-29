import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../db/DbHelper.dart';

class Update extends StatefulWidget {

  final Map<String, dynamic> contact;

  const Update({
    super.key,
    required this.contact,
  });

  @override
  State<Update> createState() => _UpdateState();
}

class _UpdateState extends State<Update> {
  TextEditingController name = TextEditingController();
  TextEditingController lname = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController email = TextEditingController();
  ImagePicker _picker = ImagePicker();

  File? imageFile;

  @override
  void initState() {
    super.initState();

    name.text = widget.contact['name'];
    lname.text = widget.contact['lname'];
    mobile.text = widget.contact['mobile'];
    email.text = widget.contact['email'];
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar
          (
            title:
            Text("Update")
        ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
           children: [
             TextField(
               controller: name,
               decoration: InputDecoration(
                 border: OutlineInputBorder(),
               ),
             ),
             SizedBox(height: 10,),

             TextField(
               controller: lname,
               decoration: InputDecoration(
                 border: OutlineInputBorder(),
               ),
             ),
             SizedBox(height: 10,),
             TextField(
               controller: mobile,
               decoration: InputDecoration(
                 border: OutlineInputBorder(),
               ),
             ),
             SizedBox(height: 10,),
             TextField(
               controller: email,
               decoration: InputDecoration(
                 border: OutlineInputBorder(),
               ),
             ),
             SizedBox(height: 10,),
             ElevatedButton(
               onPressed: () async {

                 String profile;

                 if (imageFile == null) {
                   profile = widget.contact['profile'];
                 } else {
                   profile = base64Encode(imageFile!.readAsBytesSync());
                 }

                 Map<String, dynamic> row = {
                   DbHelper.columnName: name.text,
                   DbHelper.columnLName: lname.text,
                   DbHelper.columnMobile: mobile.text,
                   DbHelper.columnEmail: email.text,
                   DbHelper.columnCategory: widget.contact['cat'],
                   DbHelper.columnProfile: profile,
                 };

                 await DbHelper.instance.updateContact(
                   widget.contact['_id'],
                   row,
                 );

                 Navigator.pop(context);

               },
               child: Text("Update"),
             )

           ],
         ),
      ),
    );
  }
}
