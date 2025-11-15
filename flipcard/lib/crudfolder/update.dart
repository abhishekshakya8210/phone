import 'package:flipcard/crudfolder/crudtutorial.dart';
import 'package:flutter/material.dart';

class Update extends StatelessWidget {
  
   Update({super.key ,
   required this.nameController,
   required this.ageController,
   required this.addressController,
   required this.id
   
   });
      
      TextEditingController nameController;
      TextEditingController ageController;
      TextEditingController addressController;
      String id;


  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
      showDialog(context: context, builder: (contect){
        return AlertDialog(
          content:  Container(
            height: 400,
            width: 500,
            child: Center(
                    child: Padding(
                    
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'CRUD ',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink),
                    ),
                    Text(
                      'Operations',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: 'Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: ageController,
                  decoration: InputDecoration(
                    hintText: 'Age',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: addressController,
                  decoration: InputDecoration(
                    hintText: 'Address',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(contect);
                    nameController.clear;
                    ageController.clear;
                    addressController.clear;
                  Crudtutorial().Update(
                    id,
                   nameController.text, 
                   ageController.text, 
                   addressController.text);
                    ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Data Updated'),
    duration: Duration(seconds: 2),
    backgroundColor: Colors.lightGreen,
  ),
);

                  },
                  style: ElevatedButton.styleFrom(
                    fixedSize: const Size(350, 50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text(
                    'UPDATE',
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink),
                  ),
                ),
              ],
            ),
                    ),
                  ),
          ),
        );
      });
    }, icon: Icon(Icons.edit));
  }
}