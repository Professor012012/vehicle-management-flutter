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
//import 'package:flutter_application_1/SecondScreen.dart';
import 'package:flutter_application_1/main.dart';

class AddEditScreen extends StatefulWidget {
  const AddEditScreen({super.key, required Vehicle vehicle});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _regNoController = TextEditingController();
  final TextEditingController _makeController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();

  final statuses = ['Active', 'In Maintenance', 'Inactive'];
  String _status = 'Active';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 201, 33, 243),
        title: Text('Adding and Editing the vehicles information'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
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

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[600],
                ),
                onPressed: () => {
                  setState(() {
                    String regNo = _regNoController.text.toString();
                    vehicles.add(
                      Vehicle(
                        regNo: regNo,
                        make: _makeController.text,
                        photo: "assets/BMW 320i.jpg",
                        year: _yearController.text,
                        status: _status.toString(),
                      ),
                    );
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
                child: Text('Cancel', style: TextStyle(color: Colors.white)),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
