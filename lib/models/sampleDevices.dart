import 'package:flutter/material.dart';
import 'device.dart';

final List<Device> sampleDevices = [
  Device(
    id: '1',
    name: 'Digital Thermometer',
    category: 'Monitoring',
    price: 1499,
    icon: Icons.thermostat,
  ),
  Device(
    id: '2',
    name: 'BP Monitor',
    category: 'Monitoring',
    price: 2499,
    icon: Icons.monitor_heart,
  ),
  Device(
    id: '3',
    name: 'Glucometer',
    category: 'Diabetes Care',
    price: 1899,
    icon: Icons.bloodtype,
  ),
  Device(
    id: '4',
    name: 'Oximeter',
    category: 'Health',
    price: 999,
    icon: Icons.monitor_heart,
  ),
  Device(
    id: '5',
    name: 'Face Mask',
    category: 'Protection',
    price: 299,
    icon: Icons.masks,
  ),
];
