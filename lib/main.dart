/*Student Initials and Numbers

LL THEOHA  222012006
PM MOTHOLO 224049648
NP MARATE 224017549
TS SITHOLE 224061529
SB THABETHE 221030472
R SINTHUMULE 223058971



PURPOSE:VEHICLE MANAGEMENT SYSTEM THAT ALLOWS USER TO ADD ,EDIT,DELETE A VEHICLE.
*/
import 'package:flutter/material.dart';
import 'package:flutter_application_1/HomeScreen.dart';

void main() {
  runApp(const MyApp());
}

//Question : Properties
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Vehicle Management App', home: HomeScreen());
  }
}

class Vehicle {
  String regNo;
  String make;
  String photo;
  String year;
  String status;

  Vehicle({
    required this.regNo,
    required this.make,
    required this.photo,
    required this.year,
    required this.status,
  });
} //end Vehicle Class

List<Vehicle> vehicles = [
  Vehicle(
    regNo: 'KDF 234FS',
    make: 'Toyota Corolla',
    photo: 'assets/Toyota Corolla.jpg',
    year: "2017",
    status: 'Active',
  ),

  Vehicle(
    regNo: 'MNA 456FS',
    make: 'Isuzu D-Max',
    photo: 'assets/Isuzu D-Max.jpg',
    year: "2020",
    status: 'Inactive',
  ),
  Vehicle(
    regNo: 'KDF 234FS',
    make: 'Hyundai i20',
    photo: 'assets/i20.jpg',
    year: "2022",
    status: 'In maintenance',
  ),

  Vehicle(
    regNo: 'KHF 200FS',
    make: 'Mercedez Benz GLE Coupe',
    photo: 'assets/gle coupe.jpg',
    year: "2013",
    status: 'Active',
  ),

  Vehicle(
    regNo: 'FRX 123FS',
    make: 'Jetta tsi',
    photo: 'assets/Jetta tsi.jpg',
    year: "2018",
    status: 'Inactive',
  ),
];
int vehicleIndex = -1;
Vehicle myStaticVehicle() {
  return Vehicle(
    regNo: vehicles[vehicleIndex].regNo,
    make: vehicles[vehicleIndex].make,
    photo: vehicles[vehicleIndex].photo,
    year: vehicles[vehicleIndex].year,
    status: vehicles[vehicleIndex].status,
  );
}
