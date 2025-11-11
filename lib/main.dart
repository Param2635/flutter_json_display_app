import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Root widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "List & Grid Demo",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CarScreen(),
    );
  }
}

// Car model
class Car {
  final String name;
  final String imageUrl;
  final double price;

  Car({required this.name, required this.imageUrl, required this.price});
}

// Sample data
final List<Car> Cars = [
  Car(
      name: "BMW M4 Coupe",
      imageUrl:
      "https://upload.wikimedia.org/wikipedia/commons/thumb/4/4d/Tuning_World_Bodensee_2018%2C_Friedrichshafen_%28OW1A0508%29.jpg/640px-Tuning_World_Bodensee_2018%2C_Friedrichshafen_%28OW1A0508%29.jpg",
      price: 81300),
  Car(
      name: "Rolls-Royce Ghost",
      imageUrl:
      "https://upload.wikimedia.org/wikipedia/commons/3/38/2025_Rolls-Royce_Ghost.jpg",
      price: 747000),
  Car(
      name: "Dodge Challenger",
      imageUrl:
      "https://upload.wikimedia.org/wikipedia/commons/4/42/Dodge_Challenger_2006_PBCd%27E.jpg",
      price: 29621),
  Car(
      name: "Lamborghini Aventador",
      imageUrl:
      "https://upload.wikimedia.org/wikipedia/commons/8/84/Lamborghini_Aventador_%2815923687249%29.jpg",
      price: 417826),
];  

class CarScreen extends StatefulWidget {
  const CarScreen({super.key});

  @override
  State<CarScreen> createState() => _CarScreenState();
}

class _CarScreenState extends State<CarScreen> {
  bool showGrid = false; // toggle between list and grid

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cars"),
        actions: [
          IconButton(
            icon: Icon(showGrid ? Icons.list : Icons.grid_on),
            onPressed: () {
              setState(() {
                showGrid = !showGrid; // List and Grid switch view
              });
            },
          ),
        ],
      ),
      body: showGrid ? buildGridView() : buildListView(),
    );
  }

  // List View
  Widget buildListView() {
    return ListView.builder(
      itemCount: Cars.length,
      itemBuilder: (context, index) {
        final Car = Cars[index];
        return ListTile(
          leading: Image.network(Car.imageUrl, width: 50, height: 50),
          title: Text(Car.name),
          subtitle: Text("\$ ${Car.price}"),
        );
      },
    );
  }

  // Grid View
  Widget buildGridView() {
    return GridView.builder(
      itemCount: Cars.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 items per row
        childAspectRatio: 3 / 4, // width : height ratio
      ),
      itemBuilder: (context, index) {
        final Car = Cars[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(Car.imageUrl, width: 80, height: 80),
              const SizedBox(height: 8),
              Text(Car.name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Text("\$ ${Car.price}"),
            ],
          ),
        );
      },
    );
  }
}
