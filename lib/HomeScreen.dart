/*Student Initials and Numbers
LL THEOHA  222012006
PM MOTHOLO 224049648
NP MARATE 224017549
TS SITHOLE 224061529
SB THABETHE 221030472
R SINTHUMULE 223058971
*/
import 'package:flutter/material.dart';
import 'package:flutter_application_1/SecondScreen.dart';
import 'package:flutter_application_1/add_edit_vehicle_screen.dart';
import 'package:flutter_application_1/main.dart';
//Question: Home Page

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // var vehicle;

    return Scaffold(
      appBar: AppBar(
        title: Text('Vehicle Manangement App'),
        backgroundColor: const Color.fromARGB(255, 201, 33, 243),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: vehicles.length,
        itemBuilder: (context, index) {
          final vehicle = vehicles[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(backgroundImage: AssetImage(vehicle.photo)),
              title: Text(
                vehicles[index].regNo,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(vehicles[index].make),
              trailing: Text(
                vehicle.status,
                style: TextStyle(fontSize: 15, color: Colors.blueGrey),
              ),
              onLongPress: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      content: const Text(
                        "Are you sure you want to remove this vehicle?",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("No"),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              vehicles.remove(vehicle);
                            });
                            // ScaffoldMessenger.of(context).showSnackBar(
                            //   SnackBar(
                            //     action: SnackBarAction(
                            //       label: "Dismiss",
                            //       onPressed: () {
                            //         ScaffoldMessenger.of(
                            //           context,
                            //         ).hideCurrentSnackBar();
                            //       },
                            //     ),
                            //     content: const Text(
                            //       "Vehicle removed successfully",
                            //     ),
                            //   ),
                            // );
                            Navigator.pop(context);
                          },
                          child: const Text("Yes"),
                        ),
                      ],
                    );
                  },
                );
              },
              onTap: () {
                //Displays apartments on tap

                setState(() {
                  vehicleIndex = index;
                  // _regNoController.text = myStaticVehicle().regNo;
                });
                print(vehicleIndex);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VehicleDetailScreen(vehicle: vehicle),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add',
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddEditScreen(
                vehicle: Vehicle(
                  regNo: '',
                  make: '',
                  photo: '',
                  year: '',
                  status: '',
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
