import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: AddMotor()),
  );
}

class AddMotor extends StatelessWidget {
  const AddMotor({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Add motor",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildTextField("Customer name", Icons.person),
              const SizedBox(height: 20),
              _buildTextField("Motor Type", Icons.person),
              const SizedBox(height: 20),
              _buildTextField("opper weight", Icons.line_weight),
              const SizedBox(height: 30),
              _buildTextField(
                "Description of the malfunction",
                Icons.build,
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              _buildCustomButton(
                "Registering the motorcycle at the workshop",
                Colors.blueAccent,
                () {
                 ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("The motor data has been successfully saved!"),
        backgroundColor: Colors.green,
      ),
    );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildCustomButton(String text, Color color, VoidCallback onPressed) {
    return TextButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}
