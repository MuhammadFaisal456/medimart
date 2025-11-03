import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/device_provider.dart';
import '../models/realtime_device.dart';

class DevicesScreen extends ConsumerWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final devicesAsync = ref.watch(devicesStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Connected Devices'),
        backgroundColor: Colors.deepPurple,
      ),
      body: devicesAsync.when(
        data: (devices) {
          if (devices.isEmpty) {
            return const Center(
              child: Text('No devices connected yet.'),
            );
          }

          return ListView.builder(
            itemCount: devices.length,
            itemBuilder: (context, index) {
              final device = devices[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: const Icon(Icons.devices_other,
                      color: Colors.deepPurple),
                  title: Text(device.name),
                  subtitle: Text('${device.status} • ${device.type}'),
                  trailing: device.lastActive != null
                      ? Text(
                    '${device.lastActive!.hour.toString().padLeft(2, '0')}:${device.lastActive!.minute.toString().padLeft(2, '0')}',
                    style: const TextStyle(color: Colors.grey),
                  )
                      : const Text('—'),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addTestDevice(ref),
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _addTestDevice(WidgetRef ref) async {
    final repo = ref.read(deviceRepositoryProvider);
    await repo.add(RealtimeDevice(
      id: '', // Firestore auto-generates
      name: 'New Device',
      status: 'Connected',
      type: 'Sensor',
      lastActive: DateTime.now(),
    ));
  }
}
