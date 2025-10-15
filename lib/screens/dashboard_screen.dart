import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('records').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final docs = snapshot.data!.docs;
        double totalFuel = 0;
        double totalService = 0;

        for (var d in docs) {
          final type = d['type'];
          final cost = (d['cost'] ?? 0).toDouble();
          if (type == 'Fuel') totalFuel += cost;
          if (type == 'Service') totalService += cost;
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Dashboard",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildCard("Total Fuel Cost", totalFuel, Colors.green),
              _buildCard("Total Service Cost", totalService, Colors.orange),
              const SizedBox(height: 16),
              Text("Last updated: ${DateFormat.yMMMd().format(DateTime.now())}")
            ],
          ),
        );
      },
    );
  }

  Widget _buildCard(String title, double value, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(Icons.attach_money, color: color),
        title: Text(title),
        subtitle: Text("\$${value.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}