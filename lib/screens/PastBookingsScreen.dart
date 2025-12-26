import 'package:flutter/material.dart';

class PastBookingsScreen extends StatelessWidget {
  const PastBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> allBookings = [
      {
        "name": "Ziad",
        "date": "2024-12-01",
        "guests": 2,
        "duration": 3,
        "pricePerUnit": 200.0,
        "durationType": "Days",
      },
      {
        "name": "Ahmad",
        "date": "2023-05-10",
        "guests": 1,
        "duration": 1,
        "pricePerUnit": 150.0,
        "durationType": "Months",
      },
    ];

    final today = DateTime.now();
    List<Map<String, dynamic>> pastBookings = allBookings.where((booking) {
      final bookingDate = DateTime.parse(booking["date"]);
      return bookingDate.isBefore(today);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Past Bookings"),
        centerTitle: true,
      ),
      body: pastBookings.isEmpty
          ? const Center(
              child: Text(
                "No past bookings",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: pastBookings.length,
              itemBuilder: (context, index) {
                final booking = pastBookings[index];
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
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}