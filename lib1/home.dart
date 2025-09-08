import 'package:flutter/material.dart';
import 'package:camera/camera.dart'; // Import the camera package

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cheque Scanner'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                _openCamera(context);
              },
              child: Text('Scan Cheque'),
            ),
          ],
        ),
      ),
    );
  }

  // Function to open the camera and scan the cheque
  void _openCamera(BuildContext context) async {
    // Ensure that the device has at least one camera available
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      // No camera available
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No camera available on this device.')),
      );
      return;
    }

    // Choose the first available camera for scanning
    final camera = cameras.first;

    // Navigate to the camera screen to scan the cheque
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CameraScreen(camera: camera),
      ),
    );
  }
}

class CameraScreen extends StatefulWidget {
  final CameraDescription camera;

  CameraScreen({required this.camera});

  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController _controller;

  @override
  void initState() {
    super.initState();
    // Create a CameraController to control the camera
    _controller = CameraController(widget.camera, ResolutionPreset.medium);

    // Initialize the controller and wait for it to be initialized
    _controller.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_controller.value.isInitialized) {
      return Container(); // Camera is not yet initialized
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Cheque Scanner'),
      ),
      body: Center(
        child: AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: CameraPreview(_controller),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Capture an image from the camera
          _captureImage(context);
        },
        child: Icon(Icons.camera),
      ),
    );
  }

  // Function to capture an image from the camera
  void _captureImage(BuildContext context) async {
    try {
      final XFile image = await _controller.takePicture();

      // TODO: Process the captured image (e.g., scan the cheque)

      // Close the camera screen and return to the home page
      Navigator.pop(context);
    } catch (e) {
      print('Error capturing image: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error capturing image. Please try again.')),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
