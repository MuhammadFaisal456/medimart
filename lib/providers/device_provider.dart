import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/realtime_device.dart';
import '../repositories/device_repository.dart';

/// Repository provider
final deviceRepositoryProvider = Provider<DeviceRepository>((ref) {
  return DeviceRepository();
});

/// Real-time stream of connected devices
final devicesStreamProvider = StreamProvider<List<RealtimeDevice>>((ref) {
  return ref.watch(deviceRepositoryProvider).getAllDevices();
});
