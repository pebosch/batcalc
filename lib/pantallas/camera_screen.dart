import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../services/ia_service.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;

  final IAService _iaService = IAService();

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      final camera = cameras.first;

      final controller = CameraController(
        camera,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await controller.initialize();

      if (!mounted) return;

      setState(() {
        _controller = controller;
      });
    } catch (e) {
      debugPrint("Error init camera: $e");
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _iaService.dispose();
    super.dispose();
  }

  Future<void> _takePhoto() async {
    try {
      if (_controller == null || !_controller!.value.isInitialized) return;

      final image = await _controller!.takePicture();

      final texto = await _iaService.reconocerTexto(image.path);
      final resultado = await Future(() {
        return _iaService.resolverOperacion(texto);
      });

      if (!mounted) return;

      final data = {
        "operacion": texto,
        "resultado": resultado,
        "image": image.path,
      };

      // 🔥 IMPORTANTE: retrasar navegación 1 frame
      Future.delayed(Duration.zero, () {
        if (mounted && Navigator.canPop(context)) {
          Navigator.pop(context, data);
        }
      });
    } catch (e) {
      debugPrint("Error cámara: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: (_controller == null || !_controller!.value.isInitialized)
          ? const Center(child: CircularProgressIndicator())
          : CameraPreview(_controller!),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellow,
        onPressed: _takePhoto,
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}
