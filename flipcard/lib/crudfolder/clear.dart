import 'package:flipcard/crudfolder/crudread/readdata.dart';
import 'package:flutter/material.dart';
import 'package:flipcard/crudfolder/crudtutorial.dart';

class Clear extends StatefulWidget {
  const Clear({super.key});

  @override
  State<Clear> createState() => _ClearState();
}

class _ClearState extends State<Clear> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ReadData
          (nameController: nameController, ageController: ageController, addressController: addressController)));
      }, child: 
      Icon(Icons.add),),
      body: Center(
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
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink),
                  ),
                  Text(
                    'Operations',
                    style: TextStyle(
                        fontSize: 35,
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
                onPressed: () async {
                  await Crudtutorial().create(
                    nameController.text,
                    ageController.text,
                    addressController.text,
                  );
                ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('you data saved'),
    duration: Duration(seconds: 2),
    backgroundColor: Colors.blue,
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
                  'SUBMIT',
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
    );
  }
}
