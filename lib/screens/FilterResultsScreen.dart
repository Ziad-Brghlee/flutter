import 'package:flutter/material.dart';
import 'BookingScreen.dart';
import 'HomeModel.dart';
class FilterResultsScreen extends StatelessWidget {
  final String? selectedGov;
  final String? selectedCity;
  final double price;
  final String durationType;
  final bool hasWifi;
  final bool hasParking;
  final bool hasAC;

  const FilterResultsScreen({
    super.key,
    this.selectedGov,
    this.selectedCity,
    required this.price,
    required this.durationType,
    required this.hasWifi,
    required this.hasParking,
    required this.hasAC,
  });

  @override
  Widget build(BuildContext context) {
    final filteredHomes = allHomes.where((home) {
      if (selectedGov != null && selectedGov!.isNotEmpty && home.gov != selectedGov) return false;
      if (selectedCity != null && selectedCity!.isNotEmpty && home.city != selectedCity) return false;
      if (price > 0 && home.price != price) return false;
      if (durationType.isNotEmpty && home.durationType != durationType) return false;
      if (hasWifi && !home.hasWifi) return false;
      if (hasParking && !home.hasParking) return false;
      if (hasAC && !home.hasAC) return false;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Results"), centerTitle: true),
      body: filteredHomes.isEmpty
          ? const Center(
              child: Text(
                "No apartments found in this area",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          : ListView.builder(
              itemCount: filteredHomes.length,
              itemBuilder: (context, index) {
                final home = filteredHomes[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     SizedBox(
                          height: 200,
                          child: PageView(
                            children: home.imageUrls.map((url) {
                              return Image.asset(
                                url,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              );
                            }).toList(),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              home.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(": ${home.gov} - City: ${home.city}"),
                            Text("Price: ${home.price} \$ / ${home.durationType}"),
                            if (home.hasWifi) const Text("✔ WiFi Internet"),
                            if (home.hasParking) const Text("✔ Parking"),
                            if (home.hasAC) const Text("✔ Air Conditioner"),
                            const SizedBox(height: 10),

                            ElevatedButton(
                              onPressed: () async {
                                final newBooking = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BookingScreen(
                                      price: home.price,
                                      durationType: home.durationType,
                                      apartmentId: home.title,
                                      apartmentName: home.title,
                                    ),
                                  ),
                                );

                                if (newBooking != null) {
                                  Navigator.pushNamed(
                                    context,
                                    "/MyBookingsScreen",
                                    arguments: newBooking,
                                  );
                                }
                              },
                              child: const Text("Go to Booking"),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}