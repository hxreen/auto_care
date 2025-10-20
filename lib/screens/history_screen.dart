import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("History"),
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
              return const Center(child: Text("No records found."));
            }

            return ListView.builder(
              itemCount: docs.length,
              itemBuilder: (context, index) {
                final doc = docs[index];
                final date = (doc['date'] as Timestamp).toDate();
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Icon(
                      doc['type'] == 'Fuel'
                          ? Icons.local_gas_station
                          : Icons.build_circle,
                      color: doc['type'] == 'Fuel' ? Colors.orange : Colors.blue,
                    ),
                    title: Text("${doc['vehicle']} - ${doc['type']}"),
                    subtitle: Text(
                        "${DateFormat.yMMMd().format(date)} | Odometer: ${doc['odometer']} km"),
                    trailing: Text("\$${(doc['amount']).toStringAsFixed(2)}"),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}