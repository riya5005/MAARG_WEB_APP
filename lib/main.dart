import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Maarg App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MainScreen(),
    );
  }
}

// 🔥 MAIN SCREEN WITH NAVIGATION
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),
    const AutoStandScreen(),
    const FareScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: "Auto Stands",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: "Fare",
          ),
        ],
      ),
    );
  }
}

// 🏠 HOME SCREEN
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: const Center(
        child: Text("Welcome to Maarg 🚀"),
      ),
    );
  }
}

// 📍 AUTO STANDS SCREEN (CONNECTED TO DJANGO API)
class AutoStandScreen extends StatefulWidget {
  const AutoStandScreen({super.key});

  @override
  State<AutoStandScreen> createState() => _AutoStandScreenState();
}

class _AutoStandScreenState extends State<AutoStandScreen> {
  List stands = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchStands();
  }

  Future<void> fetchStands() async {
    final response = await http.get(
      Uri.parse("http://192.168.1.7:8000/api/stands/")
    );

    if (response.statusCode == 200) {
      setState(() {
        stands = jsonDecode(response.body);
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Auto Stands")),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: stands.length,
              itemBuilder: (context, index) {
                final stand = stands[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(stand['name'] ?? "No Name"),
                    subtitle: Text(stand['location'] ?? "No Location"),
                  ),
                );
              },
            ),
    );
  }
}

// 💰 FARE SCREEN (NEXT WE WILL CONNECT API)
class FareScreen extends StatelessWidget {
  const FareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fare Calculator")),
      body: const Center(
        child: Text("Fare calculator coming soon 💰"),
      ),
    );
  }
}