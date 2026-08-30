import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';

class DispositivoScreen extends StatefulWidget {
  const DispositivoScreen({super.key});

  @override
  State<DispositivoScreen> createState() => _DispositivoScreenState();
}

class _DispositivoScreenState extends State<DispositivoScreen> {
  String _resumen = 'Cargando información del dispositivo...';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _cargarInfo());
  }

  Future<void> _cargarInfo() async {
    final plugin = DeviceInfoPlugin();
    String texto;
    try {
      final platform = Theme.of(context).platform;
      if (platform == TargetPlatform.android) {
        final info = await plugin.androidInfo;
        texto = 'Modelo: ${info.model}\n'
            'Fabricante: ${info.manufacturer}\n'
            'SO: Android ${info.version.release} (SDK ${info.version.sdkInt})\n'
            'Físico: ${info.isPhysicalDevice ? 'Sí' : 'Emulador'}';
      } else if (platform == TargetPlatform.iOS) {
        final info = await plugin.iosInfo;
        texto = 'Modelo: ${info.utsname.machine}\n'
            'Nombre: ${info.name}\n'
            'SO: iOS ${info.systemVersion}\n'
            'Físico: ${info.isPhysicalDevice ? 'Sí' : 'Simulador'}';
      } else {
        texto = 'Plataforma no soportada en esta demo.';
      }
    } catch (e) {
      texto = 'No se pudo leer la información del dispositivo: $e';
    }
    if (mounted) setState(() => _resumen = texto);
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Dispositivo', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text(_resumen),
          const Divider(height: 32),
          Text('Pantalla', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('Tamaño lógico: ${mq.size.width.toStringAsFixed(0)} x '
              '${mq.size.height.toStringAsFixed(0)} dp'),
          Text('Densidad (devicePixelRatio): ${mq.devicePixelRatio}'),
          Text('Orientación: ${mq.orientation.name}'),
          Text('Display features (plegables): ${mq.displayFeatures.length}'),
        ],
      ),
    );
  }
}