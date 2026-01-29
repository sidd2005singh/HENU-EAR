import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class BluetoothService {
  BluetoothDevice? _connectedDevice;
  
  // Callbacks
  Function(String deviceName)? onDeviceConnected;
  Function()? onDeviceDisconnected;
  Function(String error)? onError;
  
  // Check if Bluetooth is supported
  Future<bool> isBluetoothSupported() async {
    try {
      return await FlutterBluePlus.isSupported;
    } catch (e) {
      return false;
    }
  }
  
  // Request permissions
  Future<bool> requestPermissions() async {
    if (await Permission.bluetooth.request().isGranted &&
        await Permission.bluetoothScan.request().isGranted &&
        await Permission.bluetoothConnect.request().isGranted) {
      return true;
    }
    return false;
  }
  
  // Start scanning for devices
  Future<void> startScan({
    required Function(List<BluetoothDevice>) onDevicesFound,
  }) async {
    try {
      // Request permissions
      if (!await requestPermissions()) {
        onError?.call('Bluetooth permissions denied');
        return;
      }
      
      // Check if Bluetooth is on
      if (await FlutterBluePlus.adapterState.first != BluetoothAdapterState.on) {
        onError?.call('Please turn on Bluetooth');
        return;
      }
      
      List<BluetoothDevice> devices = [];
      
      // Start scanning
      await FlutterBluePlus.startScan(timeout: Duration(seconds: 10));
      
      // Listen to scan results
      FlutterBluePlus.scanResults.listen((results) {
        devices = results.map((r) => r.device).toList();
        onDevicesFound(devices);
      });
      
    } catch (e) {
      onError?.call('Scan failed: $e');
    }
  }
  
  // Stop scanning
  Future<void> stopScan() async {
    await FlutterBluePlus.stopScan();
  }
  
  // Connect to device
  Future<bool> connectToDevice(BluetoothDevice device) async {
    try {
      await device.connect();
      _connectedDevice = device;
      
      onDeviceConnected?.call(device.platformName);
      return true;
    } catch (e) {
      onError?.call('Connection failed: $e');
      return false;
    }
  }
  
  // Disconnect device
  Future<void> disconnect() async {
    if (_connectedDevice != null) {
      await _connectedDevice!.disconnect();
      _connectedDevice = null;
      onDeviceDisconnected?.call();
    }
  }
  
  // Check if device is connected
  bool get isConnected => _connectedDevice != null;
  
  // Get connected device name
  String? get connectedDeviceName => _connectedDevice?.platformName;
  
  // Get paired devices (for quick connect)
  Future<List<BluetoothDevice>> getPairedDevices() async {
    try {
      return await FlutterBluePlus.bondedDevices;
    } catch (e) {
      return [];
    }
  }
}

final bluetoothService = BluetoothService();