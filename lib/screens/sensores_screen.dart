import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class SensoresScreen extends StatefulWidget {
  const SensoresScreen({super.key});

  @override
  State<SensoresScreen> createState() => _SensoresScreenState();
}

class _SensoresScreenState extends State<SensoresScreen> {
  AccelerometerEvent? _accel;
  GyroscopeEvent? _gyro;
  StreamSubscription<AccelerometerEvent>? _accelSub;
  StreamSubscription<GyroscopeEvent>? _gyroSub;
  bool _permisoConcedido = false;

  @override
  void initState() {
    super.initState();
    _pedirPermisoYEscuchar();
  }

  Future<void> _pedirPermisoYEscuchar() async {
    final estado = await Permission.sensors.request();
    _permisoConcedido = estado.isGranted || estado.isLimited;

    _accelSub = accelerometerEventStream().listen((e) {
      if (mounted) setState(() => _accel = e);
    });
    _gyroSub = gyroscopeEventStream().listen((e) {
      if (mounted) setState(() => _gyro = e);
    });
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _accelSub?.cancel();
    _gyroSub?.cancel();
    super.dispose();
  }

  Widget _ejes(String titulo, double? x, double? y, double? z) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('x: ${x?.toStringAsFixed(2) ?? '-'}'),
            Text('y: ${y?.toStringAsFixed(2) ?? '-'}'),
            Text('z: ${z?.toStringAsFixed(2) ?? '-'}'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sensores', style: Theme.of(context).textTheme.headlineSmall),
          if (!_permisoConcedido)
            const Padding(
              padding: EdgeInsets.only(top: 8, bottom: 8),
              child: Text('Permiso de sensores no concedido; los valores '
                  'pueden no actualizarse en algunos dispositivos.'),
            ),
          const SizedBox(height: 12),
          _ejes('Acelerómetro', _accel?.x, _accel?.y, _accel?.z),
          const SizedBox(height: 12),
          _ejes('Giroscopio', _gyro?.x, _gyro?.y, _gyro?.z),
        ],
      ),
    );
  }
}