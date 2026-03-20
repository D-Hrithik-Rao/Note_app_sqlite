import 'package:flutter/material.dart';

class NoteDetail extends StatefulWidget {
  const NoteDetail({super.key});

  @override
  State<NoteDetail> createState() => _NoteDetailState();
}

class _NoteDetailState extends State<NoteDetail> {
  static var priorities = ['High', 'Low'];
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Note'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: <Widget>[
            ListTile(
              title: DropdownButton(
                items: priorities.map((String dropDownStringItem) {
                  return DropdownMenuItem<String>(
                    value: dropDownStringItem,
                    child: Text(dropDownStringItem),
                  );
                }).toList(),
                onChanged: (value) {},
              ),
            ),
            //third element
            Padding(padding: EdgeInsets.only(top: 15.0,bottom: 15.0),
            child: TextField(
              controller: descriptionController,
              onChanged: (value) {
                debugPrint('something changed in Description Text Field');
              },
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0)
                )
              ),
            ),
            ),
             Padding(padding: EdgeInsets.only(top: 15.0,bottom: 15.0),
            child: TextField(
              controller: titleController,
              onChanged: (value) {
                debugPrint('something changed in Title Text Field');
              },
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5.0),
                )
              ),
            ),
            ),
            //fourth element
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: <Widget>[
                  Expanded(child: ElevatedButton(onPressed: (){}, child: Text("Save"),                  
                  ),
                  ),
                   Expanded(child: ElevatedButton(onPressed: (){}, child: Text("Cancel"),
                  ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}