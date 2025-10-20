import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class AddRecordScreen extends StatefulWidget {
  const AddRecordScreen({super.key});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  final TextEditingController _vehicleController = TextEditingController();
  final TextEditingController _typeController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _odometerController = TextEditingController();
  final TextEditingController _nextOdometerController = TextEditingController();

  DateTime? _selectedDate;
  DateTime? _nextServiceDate;
  bool _isService = false;

  Future<void> _saveRecord() async {
    if (_vehicleController.text.isEmpty ||
        _typeController.text.isEmpty ||
        _amountController.text.isEmpty ||
        _selectedDate == null) return;

    final record = {
      'vehicle': _vehicleController.text.trim(),
      'type': _typeController.text.trim(),
      'amount': double.tryParse(_amountController.text.trim()) ?? 0.0,
      'notes': _notesController.text.trim(),
      'odometer': int.tryParse(_odometerController.text.trim()) ?? 0,
      'nextServiceOdometer':
          int.tryParse(_nextOdometerController.text.trim()) ?? 0,
      'date': _selectedDate,
      'nextServiceDate': _nextServiceDate,
      'createdAt': FieldValue.serverTimestamp(),
    };

    await FirebaseFirestore.instance.collection('records').add(record);

    // clear fields after saving
    _vehicleController.clear();
    _typeController.clear();
    _amountController.clear();
    _notesController.clear();
    _odometerController.clear();
    _nextOdometerController.clear();
    setState(() {
      _selectedDate = null;
      _nextServiceDate = null;
      _isService = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Record saved successfully ✅")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Add Record"),
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _vehicleController,
                decoration: const InputDecoration(labelText: "Vehicle Name"),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _isService ? 'Service' : 'Fuel',
                decoration: const InputDecoration(labelText: "Type"),
                items: const [
                  DropdownMenuItem(value: "Fuel", child: Text("Fuel")),
                  DropdownMenuItem(value: "Service", child: Text("Service")),
                ],
                onChanged: (val) {
                  setState(() {
                    _isService = val == 'Service';
                    _typeController.text = val ?? '';
                  });
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Amount (\$)"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _odometerController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Current Odometer (km)"),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: Text(_selectedDate == null
                    ? "Select Date"
                    : "Date: ${DateFormat.yMMMd().format(_selectedDate!)}"),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2035),
                  );
                  if (picked != null) {
                    setState(() => _selectedDate = picked);
                  }
                },
              ),
              if (_isService) ...[
                const SizedBox(height: 10),
                TextField(
                  controller: _nextOdometerController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Next Service Due Odometer (km)",
                  ),
                ),
                const SizedBox(height: 10),
                ListTile(
                  title: Text(_nextServiceDate == null
                      ? "Select Next Service Date"
                      : "Next Service: ${DateFormat.yMMMd().format(_nextServiceDate!)}"),
                  trailing: const Icon(Icons.event),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now().add(const Duration(days: 180)),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2035),
                    );
                    if (picked != null) {
                      setState(() => _nextServiceDate = picked);
                    }
                  },
                ),
              ],
              const SizedBox(height: 10),
              TextField(
                controller: _notesController,
                decoration: const InputDecoration(labelText: "Notes"),
                maxLines: 2,
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  onPressed: _saveRecord,
                  icon: const Icon(Icons.save),
                  label: const Text("Save Record"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}