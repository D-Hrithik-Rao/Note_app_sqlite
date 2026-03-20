import 'package:flutter/material.dart';
class NoteList extends StatefulWidget {
  const NoteList({super.key});
  @override
  State<NoteList> createState() => _NoteListState();
}
class _NoteListState extends State<NoteList> {
  int count =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Center(
            child: Text("Note Crud App",
            style: TextStyle(fontWeight: FontWeight.bold,fontFamily: 'Roboto',fontSize: 24,color: Colors.white),
            ),),),
      body:getNoteListView() ,
      floatingActionButton: FloatingActionButton(onPressed: (){},
      child: Icon(Icons.add),),
    );
  }
  ListView getNoteListView(){
   return ListView.builder(
    itemCount: count,
    itemBuilder: (context, index) {
      return Card(
        color: Colors.white,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.yellow,
            child: Icon(Icons.keyboard_arrow_right),
          ),
          title: Text('Dummy Title'),
          subtitle: Text('Dummy Date'),
          trailing: Icon(Icons.delete),
          onTap: () {
            debugPrint("Button Clicked");
          },
        ),
      );
    },
    );
  }
}