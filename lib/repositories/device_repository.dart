import '../models/realtime_device.dart';
import '../services/device_service.dart';

class DeviceRepository {
  final DeviceService _service = DeviceService();

  /// Return real-time stream of RealtimeDevice objects
  Stream<List<RealtimeDevice>> getAllDevices() => _service.getDevicesStream();

  Future<void> add(RealtimeDevice device) => _service.addDevice(device);

  Future<void> update(String id, Map<String, dynamic> data) =>
      _service.updateDevice(id, data);

  Future<void> delete(String id) => _service.deleteDevice(id);
}
