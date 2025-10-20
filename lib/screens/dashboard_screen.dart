import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Dashboard"),
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('records')
              .orderBy('date', descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final docs = snapshot.data!.docs;
            if (docs.isEmpty) {
              return const Center(child: Text("No activity recorded yet"));
            }

            double totalAmount = 0;
            final vehicleSet = <String>{};
            for (var doc in docs) {
              totalAmount += (doc['amount'] ?? 0).toDouble();
              vehicleSet.add(doc['vehicle']);
            }

            return Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Your Vehicles",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    for (var v in vehicleSet)
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.directions_car,
                              color: Colors.blueAccent),
                          title: Text(v),
                          subtitle: const Text("Tap to view details"),
                          onTap: () {
                            // open vehicle details (future expansion)
                          },
                        ),
                      ),
                    const SizedBox(height: 20),
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.payments, color: Colors.green),
                        title: const Text("Total Expenses"),
                        subtitle: Text("\$${totalAmount.toStringAsFixed(2)} spent overall"),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text("Recent Records",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    for (var doc in docs.take(5))
                      Card(
                        child: ListTile(
                          leading: Icon(
                              doc['type'] == 'Fuel'
                                  ? Icons.local_gas_station
                                  : Icons.build_circle,
                              color: doc['type'] == 'Fuel'
                                  ? Colors.orange
                                  : Colors.blue),
                          title: Text("${doc['vehicle']} - ${doc['type']}"),
                          subtitle: Text(DateFormat.yMMMd()
                              .format((doc['date'] as Timestamp).toDate())),
                          trailing:
                              Text("\$${(doc['amount']).toStringAsFixed(2)}"),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}