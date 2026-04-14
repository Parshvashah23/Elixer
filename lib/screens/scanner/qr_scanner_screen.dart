import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../utils/app_theme.dart';
import '../../widgets/neon_button.dart';
import '../../services/firestore_service.dart';
import '../stations/station_detail_screen.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  final FirestoreService _firestoreService = FirestoreService();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _lookupStation(String id) async {
    final station = await _firestoreService.getStation(id.toLowerCase().trim());
    if (!mounted) return;

    if (station != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => StationDetailScreen(station: station)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Station not found. Please check the ID.")),
      );
    }
  }

  void _showManualEntry() {
    final idController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.bgSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text("Enter Station ID", style: AppTheme.headlineMedium),
        content: TextField(
          controller: idController,
          autofocus: true,
          style: AppTheme.bodyMedium,
          decoration: const InputDecoration(
            hintText: "e.g. mira_road",
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          NeonButton(
            label: "Lookup",
            width: 100,
            onPressed: () {
              Navigator.pop(context);
              _lookupStation(idController.text);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background for camera feel
      appBar: AppBar(
        title: Text("Scan Station QR", style: AppTheme.headlineMedium),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          ValueListenableBuilder<MobileScannerState>(
            valueListenable: _controller,
            builder: (context, state, child) {
              final isTorchOn = state.torchState == TorchState.on;
              return IconButton(
                icon: Icon(isTorchOn ? Icons.flash_on : Icons.flash_off),
                onPressed: () => _controller.toggleTorch(),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.cameraswitch),
            onPressed: () => _controller.switchCamera(),
          ),
        ],
      ),
      body: Stack(
        children: [
          // The Real Camera Scanner
          MobileScanner(
            controller: _controller,
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              for (final barcode in barcodes) {
                if (barcode.rawValue != null) {
                  debugPrint('Barcode found! ${barcode.rawValue}');
                  _controller.stop();
                  _lookupStation(barcode.rawValue!);
                }
              }
            },
            placeholderBuilder: (context, child) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Iconsax.camera, color: AppTheme.textMuted, size: 64),
                  const SizedBox(height: 16),
                  Text("Initializing Camera...", style: AppTheme.bodyMedium),
                ],
              ),
            ),
          ),

          // Scan Overlay
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.primary, width: 2),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Stack(
                children: [
                  // Corner accents
                  _CornerAccent(top: -2, left: -2, rotate: 0),
                  _CornerAccent(top: -2, right: -2, rotate: 1),
                  _CornerAccent(bottom: -2, left: -2, rotate: 3),
                  _CornerAccent(bottom: -2, right: -2, rotate: 2),
                  
                  // Scanning Line
                  _ScanningLine(),
                ],
              ),
            ),
          ),

          // Bottom Controls
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  "Not working? Enter Station ID manually",
                  style: AppTheme.labelSmall.copyWith(color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: NeonButton(
                    label: "Enter ID Manually",
                    onPressed: _showManualEntry,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CornerAccent extends StatelessWidget {
  final double? top, bottom, left, right;
  final int rotate;

  const _CornerAccent({this.top, this.bottom, this.left, this.right, required this.rotate});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top, bottom: bottom, left: left, right: right,
      child: Transform.rotate(
        angle: rotate * 1.57,
        child: Container(
          width: 20, height: 20,
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppTheme.primary, width: 4),
              left: BorderSide(color: AppTheme.primary, width: 4),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScanningLine extends StatefulWidget {
  @override
  State<_ScanningLine> createState() => _ScanningLineState();
}

class _ScanningLineState extends State<_ScanningLine> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          top: 250 * _controller.value,
          left: 0, right: 0,
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(color: AppTheme.primary.withOpacity(0.5), blurRadius: 10, spreadRadius: 2),
              ],
              color: AppTheme.primary,
            ),
          ),
        );
      },
    );
  }
}
