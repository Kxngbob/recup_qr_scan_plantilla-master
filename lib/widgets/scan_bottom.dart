
/*
class ScanButton extends StatelessWidget {
  const ScanButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      child: Icon( 
        Icons.filter_center_focus,
      ),
      onPressed: () {
        print('Botó polsat!');
        //String barcodeScanRes = 'geo:39.7259514,2.9110671,16';
        String barcodeScanRes = 'https://paucasesnovescifp.cat';
        final scanListProvider =
            Provider.of<ScanListProvider>(context, listen: false);
        //ScanModel nouScan = ScanModel(valor: barcodeScanRes);
        scanListProvider.nouScan(barcodeScanRes);
        String barcodeScanRes1 = 'geo:39.7259514,2.9110671,16';
        scanListProvider.nouScan(barcodeScanRes1);
        //launchURL(context, nouScan);
      },
    );
  }
}
*/


/*

// La clase ScanButton crea un botón flotante que, al ser presionado, abre la pantalla de escaneo de códigos QR.
// Cuando se detecta un código QR, el resultado se pasa nuevamente a la pantalla anterior, donde se gestiona y almacena.
// Además, el código QR se guarda utilizando el proveedor ScanListProvider y se lanza una URL si el código es un enlace.


import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/model/scan_model.dart';
import 'package:qr_scan/utils/utils.dart';

import '../providers/scan_list_provider.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      child: const Icon(
        Icons.filter_center_focus,
      ),
      onPressed: () async {
        // Mostrar opciones al usuario
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Selecciona una opción'),
              content: const Text(
                  '¿Quieres usar la cámara o simular una dirección predefinida?'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Cerrar el diálogo
                    _simulateScan(context); // Opción de simular
                  },
                  child: const Text('Simular dirección'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Cerrar el diálogo
                    _startCameraScan(context); // Opción de usar la cámara
                  },
                  child: const Text('Usar cámara'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _simulateScan(BuildContext context) {
    // Dirección simulada
    const String simulatedResult = 'https://paucasesnovescifp.cat';
    final scanListProvider =
        Provider.of<ScanListProvider>(context, listen: false);
    ScanModel nouScan = ScanModel(valor: simulatedResult);
    scanListProvider.nouScan(simulatedResult);

    print(simulatedResult);

    // Llamar a la función para manejar el URL
    launchURL(context, nouScan);
  }

  void _startCameraScan(BuildContext context) async {
    // Get provider BEFORE await Navigator.push
    final scanListProvider =
        Provider.of<ScanListProvider>(context, listen: false);

    // Abrir la pantalla del escáner
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ScannerScreen(),
      ),
    );

    
    if (result != null && result is String) {
      final ScanModel nouScan = await scanListProvider.nouScan(result);

      print(result);

      launchURL(context, nouScan);
    }
  }
}

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Usar MobileScanner para capturar códigos QR y de barras
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escanear código'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: MobileScanner(
        onDetect: (BarcodeCapture barcodeCapture) {
          // Acceder al primer código detectado
          var barcode = barcodeCapture.barcodes.first;

          if (barcode.rawValue != null) {
            String barcodeScanRes = barcode.rawValue!;
            Navigator.pop(context, barcodeScanRes); // Pasar el resultado
          }
        },
      ),
    );
  }
}

*/






import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/model/scan_model.dart';
import 'package:qr_scan/utils/utils.dart';

import '../providers/scan_list_provider.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      child: const Icon(Icons.filter_center_focus),
      onPressed: () async {
        _startCameraScan(context);
      },
    );
  }

  void _startCameraScan(BuildContext context) async {
    final scanListProvider =
        Provider.of<ScanListProvider>(context, listen: false);

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ScannerScreen(),
      ),
    );

    if (!context.mounted) return;

    if (result != null && result is String) {
      final ScanModel nouScan = await scanListProvider.nouScan(result);

      print('QR escaneado: $result');

      launchURL(context, nouScan);
    }
  }
}

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({Key? key}) : super(key: key);

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool isScanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escanear código'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: MobileScanner(
        onDetect: (BarcodeCapture barcodeCapture) {
          if (isScanned) return;

          final barcode = barcodeCapture.barcodes.first;

          if (barcode.rawValue != null) {
            isScanned = true;

            final String barcodeScanRes = barcode.rawValue!;

            Navigator.pop(context, barcodeScanRes);
          }
        },
      ),
    );
  }
}

/*

*/