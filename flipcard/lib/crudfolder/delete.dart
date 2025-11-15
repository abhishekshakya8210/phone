import 'package:flipcard/crudfolder/crudtutorial.dart';
import 'package:flutter/material.dart';

class Delete extends StatelessWidget {
   Delete({super.key,
  required this.id});
  String id;

  @override
  Widget build(BuildContext context) {
    return IconButton
    (onPressed: (){
      Crudtutorial().Delete(id);
      ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('you data deleted'),
    duration: Duration(seconds: 2),
    backgroundColor: Colors.red,
  ),
);

    },
     icon: Icon(Icons.delete,
     color: Colors.red,));
  }
}