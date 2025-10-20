import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class VehicleDetailsScreen extends StatelessWidget {
  final String vehicleName;
  const VehicleDetailsScreen({super.key, required this.vehicleName});

  @override
  Widget build(BuildContext context) {
    final recordsRef = FirebaseFirestore.instance
        .collection('records')
        .where('vehicle', isEqualTo: vehicleName)
        .orderBy('date', descending: true);

    return Scaffold(
      appBar: AppBar(
        title: Text(vehicleName),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: recordsRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(child: Text("No records found for this vehicle."));
          }

          // Totals
          double totalFuelCost = 0;
          double totalServiceCost = 0;
          DateTime? lastServiceDate;
          DateTime? nextServiceDate;
          double? lastOdometer;

          // Filter for this month’s fuel
          final now = DateTime.now();
          final currentMonth = DateFormat('MM-yyyy').format(now);

          for (var doc in docs) {
            final data = doc.data() as Map<String, dynamic>;
            final type = data['type'] ?? '';
            final amount = (data['amount'] ?? 0).toDouble();
            final date = (data['date'] as Timestamp).toDate();

            if (type == 'Fuel') {
              final docMonth = DateFormat('MM-yyyy').format(date);
              if (docMonth == currentMonth) {
                totalFuelCost += amount;
              }
            } else if (type == 'Service') {
              totalServiceCost += amount;
              if (lastServiceDate == null || date.isAfter(lastServiceDate!)) {
                lastServiceDate = date;
                lastOdometer = data['odometer']?.toDouble();
                if (data['nextServiceDate'] != null) {
                  nextServiceDate =
                      (data['nextServiceDate'] as Timestamp).toDate();
                }
              }
            }
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Vehicle Overview",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.directions_car, color: Colors.blue),
                      title: Text(vehicleName),
                      subtitle: Text("Total Service Cost: \$${totalServiceCost.toStringAsFixed(2)}"),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text("Monthly Fuel Summary",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.local_gas_station,
                          color: Colors.green),
                      title: const Text("Fuel Cost This Month"),
                      subtitle: Text(
                          "\$${totalFuelCost.toStringAsFixed(2)} spent in ${DateFormat.MMMM().format(now)}"),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text("Last Service",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Card(
                    child: ListTile(
                      leading:
                          const Icon(Icons.build_circle, color: Colors.orange),
                      title: Text(lastServiceDate != null
                          ? "Date: ${DateFormat.yMMMd().format(lastServiceDate!)}"
                          : "No service recorded"),
                      subtitle: lastOdometer != null
                          ? Text("Odometer: ${lastOdometer!.toStringAsFixed(0)} km")
                          : const Text("Odometer data not available"),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text("Next Service Due",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Card(
                    child: ListTile(
                      leading:
                          const Icon(Icons.calendar_today, color: Colors.redAccent),
                      title: Text(nextServiceDate != null
                          ? DateFormat.yMMMd().format(nextServiceDate!)
                          : "Not scheduled"),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}