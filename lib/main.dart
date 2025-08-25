import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Employee Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const EmployeeHomePage(),
    );
  }
}

class EmployeeHomePage extends StatelessWidget {
  const EmployeeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Management"),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Manage Employees",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // Create Employee
                ElevatedButton.icon(
                  icon: const Icon(Icons.add),
                  label: const Text("Create Employee"),
                  onPressed: () {
                    // TODO: Navigate to Create Employee screen
                  },
                ),
                const SizedBox(height: 10),

                // Update Current Employee
                ElevatedButton.icon(
                  icon: const Icon(Icons.update),
                  label: const Text("Update Current Employee"),
                  onPressed: () {
                    // TODO: Navigate to Update Employee screen
                  },
                ),
                const SizedBox(height: 10),

                // View Current Employee
                ElevatedButton.icon(
                  icon: const Icon(Icons.person),
                  label: const Text("View Current Employee"),
                  onPressed: () {
                    // TODO: Navigate to View Employee screen
                  },
                ),
                const SizedBox(height: 10),

                // Remove Current Employee
                ElevatedButton.icon(
                  icon: const Icon(Icons.delete),
                  label: const Text("Remove Current Employee"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    // TODO: Handle employee deletion
                  },
                ),
                const SizedBox(height: 10),

                // View All Employees
                ElevatedButton.icon(
                  icon: const Icon(Icons.list),
                  label: const Text("View All Employees"),
                  onPressed: () {
                    // TODO: Navigate to Employee List screen
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


