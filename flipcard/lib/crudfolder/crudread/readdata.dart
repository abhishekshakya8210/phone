import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flipcard/crudfolder/crudtutorial.dart';
import 'package:flipcard/crudfolder/delete.dart';
import 'package:flipcard/crudfolder/update.dart';
import 'package:flutter/material.dart';

class ReadData extends StatelessWidget {
   ReadData({super.key,
  required this.nameController,
   required this.ageController,
   required this.addressController
   
  
  });
  //1 condition
  //2 store in list
  //3 Listview.builder
  //4 store each doc 
  //5 save id of each doc (later use)
  //6 convert to map
  //7 convert map to variable (optional)
    TextEditingController nameController;
      TextEditingController ageController;
      TextEditingController addressController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('data'),
        centerTitle: true,
      ),
      body:StreamBuilder(stream: Crudtutorial().Reading(), builder: (context,snapshot){
        if(snapshot.hasData){
          List Data = snapshot.data!.docs;
          return ListView.builder(
            itemCount: Data.length,
            scrollDirection: Axis.vertical,
            itemBuilder: (context,index){
             DocumentSnapshot eachDoc = Data[index];
             String id = eachDoc.id;
             Map<String,dynamic> map = eachDoc.data() as Map<String,dynamic>;
            String Name = map['NameAttribute'] ?? '';
            String Age = map['AgeAttribute'] ?? '';
            String Address = map['AddressAttribute'] ?? '';
 return Card(
  color: Colors.white,
elevation: 5,
   child: Padding(
     padding: const EdgeInsets.all(8.0),
     child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
       children: [
         Column(mainAxisAlignment: MainAxisAlignment.start,
         crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Text(Name,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
           Text(Age,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
           Text(Address,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
         ],),
        Row(
          children: [
            Update(nameController: nameController, ageController: ageController, addressController: addressController, id: id),
            Delete(id: id)
          ],
        ),
        
       ],
     ),
   ),
 );

          });
        }else{
          return Center(
            child: CircularProgressIndicator(),
          );
        }
      }),
    );
  }
}