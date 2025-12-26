import 'package:flutter/material.dart';

class CanceledBookingsScreen extends StatelessWidget {
  const CanceledBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Example canceled bookings list
    List<Map<String, dynamic>> canceledBookings = [
      {
        "name": "Ziad",
        "date": "2024-11-10",
        "guests": 2,
        "duration": 3,
        "pricePerUnit": 200.0,
        "durationType": "Days",
        "status": "Canceled",
      },
      {
        "name": "Ahmad",
        "date": "2023-08-05",
        "guests": 1,
        "duration": 1,
        "pricePerUnit": 150.0,
        "durationType": "Months",
        "status": "Canceled",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Canceled Bookings"),
        centerTitle: true,
      ),

      body: canceledBookings.isEmpty
          ? const Center(
              child: Text(
                "No canceled bookings",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: canceledBookings.length,
              itemBuilder: (context, index) {
                final booking = canceledBookings[index];
                final totalPrice =
                    booking["pricePerUnit"] * booking["duration"];

                return Card(
                  margin: const EdgeInsets.all(12),
                  child: ListTile(
                    title: Text("Name: ${booking["name"]}"),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Date: ${booking["date"]}"),
                        Text("Guests: ${booking["guests"]}"),
                        Text(
                            "Duration: ${booking["duration"]} ${booking["durationType"]}"),
                        Text("Total Price: $totalPrice \$"),
                        const SizedBox(height: 6),
                        const Text(
                          "Status: Canceled",
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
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