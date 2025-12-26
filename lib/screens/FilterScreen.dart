import 'package:flutter/material.dart';
import 'FilterResultsScreen.dart';
import 'MyBookingsScreen.dart';

class FilterScreen extends StatefulWidget {
  final void Function(String) onChangeLang;
  final String lang;

  const FilterScreen({
    super.key,
    required this.onChangeLang,
    required this.lang,
  });

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String? selectedCity;
  String? selectedGov;
  double price = 0;
  String durationType = "Days";

  bool hasWifi = false;
  bool hasParking = false;
  bool hasAC = false;

  final Map<String, List<String>> govCityMap = {
    "Damascus": ["Al-Maliki", "Mazzeh", "Baramkeh"],
    "Aleppo": ["Al-Jamiliya", "Azaz", "Manbij"],
    "Homs": ["Rastan", "Al-Qusayr", "Al-Hawash"],
    "Hama": ["Mharda", "Masyaf", "Salamiyah"],
    "Latakia": ["Slanfa", "Jableh", "Ras Al-Basit"],
    "Tartous": ["Drakesh", "Baniyas", "Safita"],
  };

  List<String> getCitiesForGov(String? gov) {
    return govCityMap[gov] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Filter"),
        centerTitle: true,
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "Menu",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("My Bookings"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        MyBookingsScreen(lang: widget.lang),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.language),
              title: const Text("Change Language"),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Select Language"),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          title: const Text("العربية"),
                          onTap: () {
                            widget.onChangeLang("ar");
                            Navigator.pop(context);
                          },
                        ),
                        ListTile(
                          title: const Text("English"),
                          onTap: () {
                            widget.onChangeLang("en");
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text("province", style: TextStyle(fontSize: 16)),
            DropdownButtonFormField(
              value: selectedGov,
              items: govCityMap.keys.map((gov) {
                return DropdownMenuItem(value: gov, child: Text(gov));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedGov = value;
                  selectedCity = null;
                });
              },
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),

            const SizedBox(height: 20),

            const Text("City", style: TextStyle(fontSize: 16)),
            DropdownButtonFormField(
              value: selectedCity,
              items: getCitiesForGov(selectedGov).map((city) {
                return DropdownMenuItem(value: city, child: Text(city));
              }).toList(),
              onChanged: (value) => setState(() => selectedCity = value),
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),

            const SizedBox(height: 20),

            const Text("Duration Type", style: TextStyle(fontSize: 16)),
            DropdownButtonFormField<String>(
              value: durationType,
              items: ["Days", "Months"].map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  durationType = value!;
                });
              },
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),

            const SizedBox(height: 20),

            Text("Price in USD ($durationType)",
                style: const TextStyle(fontSize: 16)),
            TextFormField(
              initialValue: price.toStringAsFixed(0),
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter price in USD",
              ),
              onChanged: (value) {
                final parsed = double.tryParse(value);
                if (parsed != null) {
                  setState(() => price = parsed);
                }
              },
            ),

            const SizedBox(height: 20),

            const Text("Features", style: TextStyle(fontSize: 16)),
            CheckboxListTile(
              title: const Text("WiFi Internet"),
              value: hasWifi,
              onChanged: (value) => setState(() => hasWifi = value!),
            ),
            CheckboxListTile(
              title: const Text("Parking"),
              value: hasParking,
              onChanged: (value) => setState(() => hasParking = value!),
            ),
            CheckboxListTile(
              title: const Text("Air Conditioner"),
              value: hasAC,
              onChanged: (value) => setState(() => hasAC = value!),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FilterResultsScreen(
                        selectedGov: selectedGov,
                        selectedCity: selectedCity,
                        price: price,
                        durationType: durationType,
                        hasWifi: hasWifi,
                        hasParking: hasParking,
                        hasAC: hasAC,
                      ),
                    ),
                  );
                },
                child: const Text("Search", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}