// lib/models/realtime_device.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class RealtimeDevice {
  final String id;
  final String name;
  final String status;       // "Connected" / "Disconnected"
  final String type;         // "Sensor", "Monitor", etc.
  final DateTime? lastActive;

  RealtimeDevice({
    required this.id,
    required this.name,
    required this.status,
    this.type = '',
    this.lastActive,
  });

  /// Factory method to create a RealtimeDevice from Firestore
  factory RealtimeDevice.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return RealtimeDevice(
      id: doc.id,
      name: data['name'] ?? '',
      status: data['status'] ?? 'Unknown',
      type: data['type'] ?? '',
      lastActive: (data['lastActive'] as Timestamp?)?.toDate(),
    );
  }

  /// Convert RealtimeDevice to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'status': status,
      'type': type,
      'lastActive': lastActive,
    };
  }
}
