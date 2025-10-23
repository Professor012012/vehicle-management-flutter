/*Student Initials and Numbers

LL THEOHA  222012006
PM MOTHOLO 224049648
NP MARATE 224017549
TS SITHOLE 224061529
SB THABETHE 221030472
R SINTHUMULE 223058971
*/
import 'package:flutter/material.dart';
import 'package:flutter_application_1/HomeScreen.dart';
import 'package:flutter_application_1/main.dart';

class EditScreen extends StatefulWidget {
  const EditScreen({super.key});
  // final Vehicle existingVehicle;
  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _makeController = TextEditingController(
    text: vehicles[vehicleIndex].make,
  );
  final TextEditingController _yearController = TextEditingController(
    text: vehicles[vehicleIndex].year,
  );
  final TextEditingController _regNoController = TextEditingController();
  // void p() {
  //   print(myStaticVehicle().regNo);
  // }

  final statuses = ['Active', 'In Maintenance', 'Inactive'];
  String _status = vehicles[vehicleIndex].status;
  @override
  Widget build(BuildContext context) {
    // _makeController.text = vehicles[vehicleIndex].regNo.toString();
    // print("Make: " + _makeController.text.toString());
    // var v = myStaticVehicle();
    // p();
    setState(() {
      _regNoController.text = myStaticVehicle().regNo;
    });
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 201, 33, 243),
        title: Text('EDIT VEHICLE'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                // initialValue: _regNoController,
                controller: _regNoController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Registration number",
                  prefixIcon: Icon(Icons.car_repair_outlined),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Registration number is required";
                  }
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return "Enter a registration number";
                  }
                  return value;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _makeController,
                keyboardType: TextInputType.name,
                decoration: const InputDecoration(
                  labelText: "Make and Model",
                  prefixIcon: Icon(Icons.precision_manufacturing),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Make and Model must be added";
                  }

                  return value;
                },
              ),
              const SizedBox(height: 24),

              TextFormField(
                controller: _yearController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Year",
                  prefixIcon: Icon(Icons.car_repair_outlined),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter the production year";
                  }
                  if (!RegExp(r'^[0-4]+$').hasMatch(value)) {
                    return "Enter a numeric number from 0-4";
                  }
                  return value;
                },
              ),

              const SizedBox(height: 24),

              DropdownButtonFormField(
                value: _status,
                items: statuses
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (val) => setState(() => _status = val!),
              ),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[600],
                    ),

                    onPressed: () => {
                      // statuses
                      setState(() {
                        if (myStaticVehicle().make != _makeController.text) {
                          vehicles[vehicleIndex].make = _makeController.text
                              .toString();
                        }
                        if (myStaticVehicle().status != _status) {
                          vehicles[vehicleIndex].status = _status;
                        }
                        if (myStaticVehicle().regNo != _regNoController.text) {
                          vehicles[vehicleIndex].regNo = _regNoController.text
                              .toString();
                        }
                        if (myStaticVehicle().year != _yearController.text) {
                          vehicles[vehicleIndex].year = _yearController.text
                              .toString();
                        }
                      }),

                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      ),
                    },
                    child: Text('Save', style: TextStyle(color: Colors.white)),
                  ),
                  SizedBox(height: 20),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 247, 7, 7),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Cancel',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
