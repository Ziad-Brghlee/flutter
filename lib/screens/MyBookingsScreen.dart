import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'EditBookingScreen.dart';

class MyBookingsScreen extends StatefulWidget {
  final String lang;

  const MyBookingsScreen({
    super.key,
    required this.lang,
  });

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  List<Map<String, dynamic>> allBookings = [];
  Map<String, dynamic>? pendingBooking;

  @override
  void initState() {
    super.initState();
    loadBookings();
  }

  Future<void> loadBookings() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("bookings");

    if (data != null) {
      setState(() {
        allBookings = List<Map<String, dynamic>>.from(jsonDecode(data));
      });
    }
  }

  Future<void> saveBookings() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("bookings", jsonEncode(allBookings));
  }

  DateTime fixDate(String date) {
    DateTime? d = DateTime.tryParse(date);
    if (d != null) return d;

    if (date.contains("/")) {
      final p = date.split("/");
      return DateTime(int.parse(p[2]), int.parse(p[1]), int.parse(p[0]));
    }

    if (date.contains("-")) {
      final p = date.split("-");
      return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
    }

    throw Exception("Invalid date format: $date");
  }

  bool isDateAvailable(String from, String to, String apartmentId) {
    DateTime newStart = fixDate(from);
    DateTime newEnd = fixDate(to);

    for (var booking in allBookings) {
      if (booking["apartmentId"] == apartmentId) {
        DateTime existingStart = fixDate(booking["start date"]);
        DateTime existingEnd = fixDate(booking["End date"]);

        bool overlap =
            newStart.isBefore(existingEnd) && newEnd.isAfter(existingStart);
        if (overlap) {
          return false;
        }
      }
    }
    return true;
  }

  Future<void> handleNewBooking(Map<String, dynamic> newBooking) async {
    final apartmentId = newBooking["apartmentId"];
    final from = newBooking["start date"];
    final to = newBooking["End date"];

    if (apartmentId == null || from == null || to == null) {
      pendingBooking = null;
      return;
    }

    if (!isDateAvailable(from, to, apartmentId)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("❌ هذه الشقة محجوزة في هذا النطاق الزمني!"),
          backgroundColor: Colors.red,
        ),
      );
      pendingBooking = null;
      return;
    }

    newBooking["status"] = "pending";
    allBookings.add(newBooking);
    await saveBookings();

    setState(() {});
    pendingBooking = null;
  }

  @override
  Widget build(BuildContext context) {
    final newBooking =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (newBooking != null && pendingBooking == null) {
      pendingBooking = newBooking;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        handleNewBooking(newBooking);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Bookings"),
        centerTitle: true,
      ),
      body: allBookings.isEmpty
          ? const Center(
              child: Text(
                "No bookings yet",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: allBookings.length,
              itemBuilder: (context, index) {
                final booking = allBookings[index];
                final totalPrice =
                    (booking["pricePerUnit"] ?? 0) * (booking["duration"] ?? 0);

                return Card(
                  margin: const EdgeInsets.all(12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Apartment: ${booking["apartmentName"] ?? "غير محدد"}"),
                        Text("Name: ${booking["name"] ?? "غير محدد"}"),
                        Text("start date: ${booking["start date"] ?? "غير محدد"}"),
                        Text("End date: ${booking["End date"] ?? "غير محدد"}"),
                        Text("Duration: ${booking["duration"] ?? "?"} ${booking["durationType"] ?? ""}"),
                        Text("Total Price: $totalPrice \$"),
                        Text(
                          "Status: ${booking["status"]}",
                          style: TextStyle(
                            color: booking["status"] == "pending"
                                ? Colors.orange
                                : Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            if (booking["status"] == "pending")
                              ElevatedButton(
                                onPressed: () async {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => EditBookingScreen(
                                        oldName: booking["name"] ?? "",
                                        oldDate: booking["start date"] ?? "",
                                        oldDurationValue:
                                            booking["duration"] ?? 1,
                                        price: booking["pricePerUnit"] ?? 0,
                                        durationType:
                                            booking["durationType"] ?? "Days",
                                      ),
                                    ),
                                  );

                                  if (result != null) {
                                    setState(() {
                                      booking["name"] = result["name"];
                                      booking["start date"] = result["date"];
                                      booking["duration"] = result["duration"];
                                    });
                                    saveBookings();
                                  }
                                },
                                child: const Text("Edit"),
                              ),
                            const SizedBox(width: 10),
                            if (booking["status"] == "pending")
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                                onPressed: () {
                                  setState(() {
                                    allBookings.removeAt(index);
                                  });
                                  saveBookings();
                                },
                                child: const Text("Cancel"),
                              ),
                          ],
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