import 'package:flutter/material.dart';

class EditBookingScreen extends StatefulWidget {
  final String oldName;
  final String oldDate;
  final int oldDurationValue;
  final double price;
  final String durationType;

   EditBookingScreen({
    super.key,
    required this.oldName,
    required this.oldDate,
    required this.oldDurationValue,
    required this.price,
    required this.durationType,
  });

  @override
  State<EditBookingScreen> createState() => _EditBookingScreenState();
}

class _EditBookingScreenState extends State<EditBookingScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _dateController;

  late int _durationValue;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.oldName);
    _dateController = TextEditingController(text: widget.oldDate);

    _durationValue = widget.oldDurationValue;
  }

  @override
  Widget build(BuildContext context) {
    final String unitLabel = widget.durationType;
    final int maxUnits = unitLabel == "Months" ? 24 : 30;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Booking"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter the name" : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _dateController,
                decoration: const InputDecoration(
                  labelText: "Booking Date",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                readOnly: true,
                onTap: () async {
                  final pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                  );
                  if (pickedDate != null) {
                    _dateController.text =
                        "${pickedDate.year}-${pickedDate.month}-${pickedDate.day}";
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? "Select a date" : null,
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Number of $unitLabel:"),
                  DropdownButton<int>(
                    value: _durationValue,
                    items: List.generate(maxUnits, (index) => index + 1)
                        .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text("$e $unitLabel"),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _durationValue = value ?? 1;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final double totalPrice =
                        widget.price * _durationValue;

                    Navigator.pop(context, {
                      "name": _nameController.text,
                      "date": _dateController.text,
                      "duration": _durationValue,
                      "totalPrice": totalPrice,
                    });
                  }
                },
                child: const Text("Save Changes"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}