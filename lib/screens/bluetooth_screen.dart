import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/bluetooth_service.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BluetoothScreen extends StatefulWidget {
  final UserModel user;
  const BluetoothScreen({Key? key, required this.user}) : super(key: key);

  @override
  State<BluetoothScreen> createState() => _BluetoothScreenState();
}

class _BluetoothScreenState extends State<BluetoothScreen> {
  List<BluetoothDevice> _devices = [];
  bool _isScanning = false;

  @override
  void initState() {
    super.initState();
    bluetoothService.onDeviceConnected = (name) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen(user: widget.user.copyWith(earbudsName: name))),
      );
    };
  }

  void _startScan() {
    setState(() => _isScanning = true);
    bluetoothService.startScan(onDevicesFound: (devices) {
      setState(() => _devices = devices);
    });
    Future.delayed(Duration(seconds: 10), () {
      setState(() => _isScanning = false);
      bluetoothService.stopScan();
    });
  }

  void _skipBluetooth() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen(user: widget.user)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Connect Device')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(Icons.bluetooth, size: 80, color: AppTheme.sage),
                SizedBox(height: 20),
                Text('Connect your earbuds or neckband', textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _isScanning ? null : _startScan,
                  child: Text(_isScanning ? 'Scanning...' : 'Scan for Devices'),
                ),
                TextButton(onPressed: _skipBluetooth, child: Text('Skip (Use Phone)')),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _devices.length,
              itemBuilder: (context, index) {
                final device = _devices[index];
                return ListTile(
                  leading: Icon(Icons.bluetooth),
                  title: Text(device.platformName.isEmpty ? 'Unknown' : device.platformName),
                  onTap: () => bluetoothService.connectToDevice(device),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}