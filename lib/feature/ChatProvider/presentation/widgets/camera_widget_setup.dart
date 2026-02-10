import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraWidgetSetUp extends StatefulWidget {
  const CameraWidgetSetUp({super.key});

  @override
  State<CameraWidgetSetUp> createState() => _CameraWidgetSetUpState();
}

class _CameraWidgetSetUpState extends State<CameraWidgetSetUp> {
  List<CameraDescription>cameras = [];
  CameraController? _cameraController;

  @override
  void initState() {
    super.initState();
    _setUpCameraController();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }

  Future<void> _setUpCameraController() async {
    List<CameraDescription>_cameras = await availableCameras();
    if (_cameras.isNotEmpty) {
      setState(() {
        cameras = _cameras;
        _cameraController = CameraController(
            _cameras.first,
            ResolutionPreset.high);
      });
      _cameraController?.initialize().then((_) {
        setState(() {

        });
      });
    }
  }
}
