// import 'package:flutter/material.dart';
// import 'package:firebase_database/firebase_database.dart';
//
// class MonitorScreen extends StatefulWidget {
//   const MonitorScreen({super.key});
//
//   @override
//   State<MonitorScreen> createState() => _MonitorScreenState();
// }
//
// class _MonitorScreenState extends State<MonitorScreen> {
//   final ref = FirebaseDatabase.instance.ref('irrigation_system');
//   bool _autoMode = true;
//   bool _pumpState = false;
//   double _threshold = 520;
//
//   void _updateFirebase(String key, dynamic value) {
//     ref.update({key: value});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder(
//       stream: ref.onValue,
//       builder: (context, snapshot) {
//         if (!snapshot.hasData) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         final event = snapshot.data as DatabaseEvent;
//         final raw = event.snapshot.value;
//         if (raw == null) {
//           return const Center(child: Text('Waiting for device data...'));
//         }
//
//         final data = Map<String, dynamic>.from(raw as Map);
//         final moist = data['moisture'] ?? 0;
//         final temp = data['temperature'] ?? 0;
//         final hum = data['humidity'] ?? 0;
//         _autoMode = data['auto_mode'] ?? true;
//         _pumpState = data['pump_state'] ?? false;
//         _threshold = (data['moisture_threshold'] ?? 520).toDouble();
//
//         return Padding(
//           padding: const EdgeInsets.all(16),
//           child: ListView(
//             children: [
//               const Text(
//                 "🌿 Smart Irrigation Monitor",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 16),
//
//               Card(
//                 child: ListTile(
//                   leading: const Icon(Icons.water_drop),
//                   title: const Text('Soil Moisture'),
//                   subtitle: Text('$moist %'),
//                 ),
//               ),
//               Card(
//                 child: ListTile(
//                   leading: const Icon(Icons.thermostat),
//                   title: const Text('Temperature'),
//                   subtitle: Text('$temp °C'),
//                 ),
//               ),
//               Card(
//                 child: ListTile(
//                   leading: const Icon(Icons.cloud),
//                   title: const Text('Humidity'),
//                   subtitle: Text('$hum %'),
//                 ),
//               ),
//               const Divider(),
//
//               // AUTO MODE
//               SwitchListTile(
//                 title: const Text('Auto Mode'),
//                 subtitle: const Text('Let system control pump automatically'),
//                 value: _autoMode,
//                 onChanged: (v) {
//                   setState(() => _autoMode = v);
//                   _updateFirebase('auto_mode', v);
//                 },
//               ),
//
//               // MANUAL PUMP
//               SwitchListTile(
//                 title: const Text('Pump Control'),
//                 subtitle: _autoMode
//                     ? const Text('Disabled while Auto Mode is ON')
//                     : const Text('Manually turn pump ON/OFF'),
//                 value: _pumpState,
//                 onChanged: _autoMode
//                     ? null // Disable in auto mode
//                     : (v) {
//                   setState(() => _pumpState = v);
//                   _updateFirebase('pump_state', v);
//                 },
//                 activeColor: Colors.green,
//               ),
//
//               // THRESHOLD SLIDER
//               const SizedBox(height: 12),
//               ListTile(
//                 leading: const Icon(Icons.tune),
//                 title: const Text('Moisture Threshold'),
//                 subtitle:
//                 Text('Current threshold: ${_threshold.toInt()}'),
//                 trailing: SizedBox(
//                   width: 180,
//                   child: Slider(
//                     min: 200,
//                     max: 900,
//                     divisions: 70,
//                     value: _threshold.clamp(200, 900),
//                     label: _threshold.toStringAsFixed(0),
//                     onChanged: (val) {
//                       setState(() => _threshold = val);
//                       _updateFirebase('moisture_threshold', val.toInt());
//                     },
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 24),
//               Center(
//                 child: Text(
//                   _autoMode
//                       ? "🟢 Auto Mode Active — Pump controlled by moisture level"
//                       : (_pumpState
//                       ? "💧 Pump is ON (Manual)"
//                       : "⛔ Pump is OFF (Manual)"),
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.blueGrey,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class MonitorScreen extends StatefulWidget {
  const MonitorScreen({super.key});

  @override
  State<MonitorScreen> createState() => _MonitorScreenState();
}

class _MonitorScreenState extends State<MonitorScreen> {
  final ref = FirebaseDatabase.instance.ref('irrigation_system');

  bool _autoMode = true;
  bool _pumpState = false;
  double _threshold = 40; // %

  // Helper to update Firebase fields
  void _updateFirebase(String key, dynamic value) async {
    try {
      await ref.update({key: value});
      debugPrint("✅ Updated $key → $value");
    } catch (e) {
      debugPrint("⚠️ Firebase update failed: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: ref.onValue,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final event = snapshot.data as DatabaseEvent;
        final raw = event.snapshot.value;
        if (raw == null) {
          return const Center(child: Text('Waiting for device data...'));
        }

        final data = Map<String, dynamic>.from(raw as Map);

        // Read sensor values safely
        final moist = (data['moisture'] ?? 0);
        final temp = (data['temperature'] ?? 0);
        final hum = (data['humidity'] ?? 0);

        // FIX 1 — Always convert int/double safely using num
        try {
          _threshold =
              (data['moisture_threshold'] as num).toDouble().clamp(0, 100);
        } catch (_) {
          _threshold = 40;
        }

        // FIX 2 — Booleans read safely
        _autoMode = (data['auto_mode'] ?? true);
        _pumpState = (data['pump_state'] ?? false);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const Text(
                "🌿 Smart Irrigation Monitor",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Soil Moisture
              Card(
                child: ListTile(
                  leading: const Icon(Icons.water_drop),
                  title: const Text('Soil Moisture'),
                  subtitle: Text('$moist %'),
                ),
              ),

              // Temperature
              Card(
                child: ListTile(
                  leading: const Icon(Icons.thermostat),
                  title: const Text('Temperature'),
                  subtitle: Text('$temp °C'),
                ),
              ),

              // Humidity
              Card(
                child: ListTile(
                  leading: const Icon(Icons.cloud),
                  title: const Text('Humidity'),
                  subtitle: Text('$hum %'),
                ),
              ),

              const Divider(),

              // Auto Mode Switch
              SwitchListTile(
                title: const Text('Auto Mode'),
                subtitle: const Text('Let system control pump automatically'),
                value: _autoMode,
                onChanged: (v) {
                  setState(() => _autoMode = v);
                  _updateFirebase('auto_mode', v);

                  if (v == true) {
                    // When switching to Auto Mode, disable pump_state
                    _updateFirebase('pump_state', false);
                  }
                },
                activeColor: Colors.green,
              ),

              // Pump Control Switch (disabled in auto mode)
              SwitchListTile(
                title: const Text('Pump Control'),
                subtitle: _autoMode
                    ? const Text('Disabled while Auto Mode is ON')
                    : const Text('Manually turn pump ON/OFF'),
                value: _pumpState,
                onChanged: _autoMode
                    ? null
                    : (v) {
                  setState(() => _pumpState = v);
                  _updateFirebase('pump_state', v);
                },
                activeColor: Colors.green,
              ),

              // Moisture Threshold Slider
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.tune),
                title: const Text('Moisture Threshold'),
                subtitle: Text('Current threshold: ${_threshold.toInt()}%'),
                trailing: SizedBox(
                  width: 180,
                  child: Slider(
                    min: 0,
                    max: 100,
                    divisions: 100,
                    value: _threshold,
                    label: _threshold.toStringAsFixed(0),
                    onChanged: (val) {
                      setState(() => _threshold = val);
                      _updateFirebase('moisture_threshold', val.toInt());
                    },
                    activeColor: Colors.green,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Pump Status Indicator
              Center(
                child: Text(
                  _autoMode
                      ? "🟢 Auto Mode Active — Pump controlled by moisture"
                      : (_pumpState
                      ? "💧 Pump is ON (Manual)"
                      : "⛔ Pump is OFF (Manual)"),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.blueGrey,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
