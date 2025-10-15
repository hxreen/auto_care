import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/record_model.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('records')
          .orderBy('date', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final records = snapshot.data!.docs
            .map((doc) => RecordModel.fromSnapshot(doc))
            .toList();

        if (records.isEmpty) {
          return const Center(child: Text("No records found."));
        }

        return ListView.builder(
          itemCount: records.length,
          itemBuilder: (context, index) {
            final r = records[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: Icon(
                  r.type == "Fuel" ? Icons.local_gas_station : Icons.build,
                  color: r.type == "Fuel" ? Colors.green : Colors.orange,
                ),
                title: Text("${r.type}: \$${r.cost.toStringAsFixed(2)}"),
                subtitle: Text(
                  "${r.description}\n${DateFormat.yMMMd().format(r.date)}",
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    await FirebaseFirestore.instance
                        .collection('records')
                        .doc(r.id)
                        .delete();
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}