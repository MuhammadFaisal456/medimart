import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/realtime_device.dart';

class DeviceService {
  final _devicesRef = FirebaseFirestore.instance.collection('devices');

  /// Real-time stream of all connected devices
  Stream<List<RealtimeDevice>> getDevicesStream() {
    return _devicesRef.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => RealtimeDevice.fromFirestore(doc))
          .toList();
    });
  }

  /// Add a new device to Firestore
  Future<void> addDevice(RealtimeDevice device) async {
    await _devicesRef.add(device.toMap());
  }

  /// Update an existing device
  Future<void> updateDevice(String id, Map<String, dynamic> data) async {
    await _devicesRef.doc(id).update(data);
  }

  /// Delete a device
  Future<void> deleteDevice(String id) async {
    await _devicesRef.doc(id).delete();
  }
}
