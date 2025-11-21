import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class CropSuggestScreen extends StatelessWidget {
  const CropSuggestScreen({super.key});

  List<String> suggest(num moisture, num temp, num hum) {
    final List<String> crops = [];
    if (moisture > 650 && hum > 60 && temp >= 24 && temp <= 34) {
      crops.addAll(['Rice', 'Jute', 'Sugarcane']);
    } else if (moisture >= 450 && moisture <= 650 && temp >= 20 && temp <= 30 && hum >= 40 && hum <= 70) {
      crops.addAll(['Maize', 'Soybean', 'Turmeric']);
    } else if (moisture < 500 && temp >= 18 && temp <= 26 && hum >= 30 && hum <= 60) {
      crops.addAll(['Wheat', 'Chickpea', 'Mustard']);
    } else {
      crops.add('Check local soil test / pH');
    }
    return crops;
  }

  @override
  Widget build(BuildContext context) {
    final ref = FirebaseDatabase.instance.ref('irrigation_system');
    return StreamBuilder(
      stream: ref.onValue,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final data = Map<String, dynamic>.from((snapshot.data as DatabaseEvent).snapshot.value as Map);
        final moist = data['moisture'] ?? 0;
        final temp = data['temperature'] ?? 0;
        final hum = data['humidity'] ?? 0;
        final crops = suggest(moist, temp, hum);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Current Readings: Moist $moist | Temp $temp°C | Hum $hum%', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            const Text('Recommended Crops:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...crops.map((c) => Card(child: ListTile(leading: const Icon(Icons.eco), title: Text(c)))),
          ]),
        );
      },
    );
  }
}
