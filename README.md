<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>SmarIOT – Smart Irrigation System</title>
<style>
    body { font-family: Arial, sans-serif; line-height: 1.6; padding: 20px; }
    h1, h2, h3, h4 { color: #2e7d32; }
    code { background: #f4f4f4; padding: 4px; border-radius: 4px; }
    pre { background: #f4f4f4; padding: 10px; border-radius: 6px; overflow-x: auto; }
    table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
    table, th, td { border: 1px solid #ccc; }
    th, td { padding: 10px; text-align: left; }
    .emoji { font-size: 22px; }
</style>
</head>
<body>

<h1 class="emoji">🌱 SmarIOT — Smart Irrigation System</h1>
<p><strong>Arduino + NodeMCU (ESP8266) + Firebase + Flutter App</strong></p>

<p>A complete IoT-based precision irrigation system with real-time monitoring, 
automatic/manual pump control, adjustable moisture thresholds, and crop recommendations.</p>

<hr>

<h2>📘 Table of Contents</h2>
<ul>
<li>Project Overview</li>
<li>Main Features</li>
<li>System Architecture</li>
<li>Hardware Components</li>
<li>Wiring & Circuit Diagram</li>
<li>Firmware Overview</li>
<li>Flutter App Overview</li>
<li>Firebase Configuration</li>
<li>Realtime Database Structure</li>
<li>Setup Guide</li>
<li>Troubleshooting</li>
<li>Safety Notes</li>
<li>Future Enhancements</li>
<li>Project Folder Structure</li>
<li>License</li>
</ul>

<hr>

<h2 id="project-overview">🚀 Project Overview</h2>
<p><strong>SmarIOT</strong> automates irrigation by monitoring soil moisture, temperature, and humidity.  
Water pump is controlled based on Auto Mode or manually through the mobile app.  
Firebase ensures real-time data sync.</p>

<hr>

<h2 id="main-features">⭐ Main Features</h2>
<ul>
<li>🌡 Real-time monitoring</li>
<li>🤖 Auto Pump Control</li>
<li>📱 Manual Pump Control</li>
<li>🎚 Moisture Threshold Adjustment</li>
<li>🔥 Realtime Firebase Sync</li>
<li>🌾 Crop Recommendation System</li>
<li>⚡ Safe and fail-proof logic</li>
</ul>

<hr>

<h2 id="system-architecture">🧠 System Architecture</h2>
<pre>
[Sensors: DHT11, Soil Sensor] 
        ↓ 
   Arduino UNO
        ↓ (Serial TX)
   NodeMCU ESP8266
        ↓ ↑
  Firebase Realtime Database
        ↓ ↑
  Flutter Android App
</pre>

<hr>

<h2 id="hardware-components">🔌 Hardware Components</h2>
<table>
<tr><th>Component</th><th>Purpose</th></tr>
<tr><td>Arduino UNO</td><td>Senses humidity, temperature, soil moisture</td></tr>
<tr><td>NodeMCU ESP8266</td><td>Processes data, Firebase sync, pump logic</td></tr>
<tr><td>DHT11</td><td>Temperature/humidity</td></tr>
<tr><td>Soil Moisture Sensor</td><td>Detects soil dryness/wetness</td></tr>
<tr><td>Relay</td><td>Controls water pump</td></tr>
<tr><td>Pump</td><td>Waters the crop</td></tr>
<tr><td>9V Battery</td><td>Powers pump</td></tr>
</table>

<hr>

<h2>🪛 Wiring & Circuit Diagram (100% Tested)</h2>

<h3>🔵 Arduino UNO → Sensors</h3>
<table>
<tr><th>Arduino Pin</th><th>Component</th></tr>
<tr><td>5V</td><td>DHT11 VCC, Soil Sensor VCC</td></tr>
<tr><td>GND</td><td>All GNDs + NodeMCU GND</td></tr>
<tr><td>D7</td><td>DHT11 Data</td></tr>
<tr><td>A0</td><td>Soil Sensor Analog Output</td></tr>
<tr><td>TX (Pin 1)</td><td>NodeMCU RX (D7)</td></tr>
</table>

<h3>🟣 NodeMCU → Relay + Arduino</h3>
<table>
<tr><th>NodeMCU Pin</th><th>Connected To</th></tr>
<tr><td>D7 (RX)</td><td>Arduino TX</td></tr>
<tr><td>D1</td><td>Relay IN</td></tr>
<tr><td>VIN</td><td>Relay VCC</td></tr>
<tr><td>GND</td><td>Common GND</td></tr>
</table>

<h3>🟢 Relay → Pump → Battery</h3>
<pre>
Battery + → Relay COM
Relay NO → Pump +
Pump – → Battery –
Relay IN → NodeMCU D1
Relay VCC → 5V
Relay GND → Common GND
</pre>

<hr>

<h2 id="firmware-overview">🔧 Firmware Overview</h2>

<h3>Arduino UNO</h3>
<ul>
<li>Reads sensors</li>
<li>Maps moisture correctly</li>
<li>Sends CSV line via serial</li>
</ul>

<h3>NodeMCU</h3>
<ul>
<li>Receives Arduino data</li>
<li>Controls relay</li>
<li>Uploads readings to Firebase</li>
<li>Downloads control states</li>
</ul>

<hr>

<h2 id="flutter-app-overview">📱 Flutter App Overview</h2>
<ul>
<li>Stream-based real-time dashboard</li>
<li>Auto Mode switch</li>
<li>Manual Pump switch</li>
<li>Moisture threshold slider</li>
<li>Crop Recommendation page</li>
<li>Government Schemes page</li>
</ul>

<hr>

<h2 id="database">🗄 Realtime Database Structure</h2>
<pre>
irrigation_system
 ├── temperature: 27.5
 ├── humidity: 55
 ├── moisture: 43
 ├── pump_state: false
 ├── auto_mode: true
 ├── moisture_threshold: 40
 └── ph: 6.5 (optional)
</pre>

<hr>

<h2 id="setup-guide">🧩 Step-by-Step Setup Guide</h2>
<ol>
<li>Connect all sensors & relay</li>
<li>Upload Arduino code</li>
<li>Upload NodeMCU code</li>
<li>Configure Firebase</li>
<li>Run Flutter App</li>
</ol>

<hr>

<h2 id="troubleshooting">🛠 Troubleshooting</h2>
<ul>
<li><strong>Relay always ON?</strong>: Check relay logic (active LOW/HIGH)</li>
<li><strong>Moisture inverted?</strong>: Fix map() dry/wet values</li>
<li><strong>Firebase token error?</strong>: Recheck Database URL</li>
<li><strong>Pump not running?</strong>: Check wiring + battery</li>
</ul>

<hr>

<h2 id="safety-notes">⚠ Safety Notes</h2>
<ul>
<li>Never power pump from Arduino/NodeMCU</li>
<li>Keep soil probes dry when unused</li>
<li>Use waterproof casing near water</li>
</ul>

<hr>

<h2 id="future-enhancements">🌾 Future Enhancements</h2>
<ul>
<li>pH Sensor</li>
<li>NPK Sensor</li>
<li>Rain prediction</li>
<li>ML-based crop recommendation</li>
<li>Solar powered unit</li>
<li>OTA firmware updates</li>
</ul>

<hr>

<h2 id="project-structure">📁 Project Folder Structure</h2>
<pre>
SmarIOT/
├── arduino/
│   └── arduino_sensor.ino
├── nodemcu/
│   └── nodemcu_controller.ino
├── flutter_app/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── firebase_options.dart
│   │   └── screens/
│   ├── android/
│   └── pubspec.yaml
└── README.md
</pre>

<hr>

<h2 id="license">📜 License</h2>
<p>MIT License — free to use, modify, and distribute.</p>

<hr>

<h3>👨‍💻 Maintainer</h3>
<p><strong>Kiran M</strong><br>
GitHub: <a href="https://github.com/kiran159-gif">kiran159-gif</a></p>

</body>
</html>
# smart_irrigation_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
