import 'package:cloud_firestore/cloud_firestore.dart';

 //1 =clear

class Crudtutorial {
  // CRUD ka Create method
  final CollectionReference obj =
      FirebaseFirestore.instance.collection('crud'); // Firestore me collection ka naam crud hai

  Future<DocumentReference<Object?>> create(
    String name,
    String age,
    String address,
  ) {
    return obj.add({
      "NameAttribute": name,
      "AgeAttribute": age,
      "AddressAttribute": address,
    });
  }
   //2 read

 Stream<QuerySnapshot> Reading(){

  return obj.snapshots();
 }

 //Update
 Future<void> Update(
  String id,
   String name,
    String age,
    String address,
 ){
  return obj.doc(id).update({
    "NameAttribute": name,
    "AgeAttribute": age,
    "AddressAttribute": address,
  });
 }


 //Delete

 Future<void> Delete(String id){
  return obj.doc(id).delete();
 }

}
 

