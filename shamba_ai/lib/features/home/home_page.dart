import 'package:camera/camera.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mapbox_gl/mapbox_gl.dart';

import '../../config/localization/app_localizations.dart';
import '../../core/constants/env.dart';
import '../../core/network/connectivity_service.dart';
import '../../core/services/local_db_service.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  CameraController? _cameraController;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;
    _cameraController = CameraController(cameras.first, ResolutionPreset.medium);
    await _cameraController?.initialize();
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final connectivityAsync = ref.watch(connectivityProvider);
    final db = ref.watch(localDbProvider);
    final localization = AppLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        connectivityAsync.maybeWhen(
          data: (result) => result == ConnectivityResult.none
              ? Card(
                  color: Colors.orange.shade100,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(localization.offlineBanner),
                  ),
                )
              : const SizedBox.shrink(),
          orElse: () => const SizedBox.shrink(),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 280,
          child: MapWidget(token: Env.mapboxToken),
        ),
        const SizedBox(height: 24),
        _cameraController == null
            ? const Center(child: CircularProgressIndicator())
            : SizedBox(
                height: 200,
                child: CameraPreview(_cameraController!),
              ),
        const SizedBox(height: 24),
        db.when(
          data: (_) => ElevatedButton(
            onPressed: _createFieldNote,
            child: const Text('Save field note offline'),
          ),
          loading: () => const CircularProgressIndicator(),
          error: (err, stack) => Text('Database error: $err'),
        ),
      ],
    );
  }

  Future<void> _createFieldNote() async {
    await FirebaseFirestore.instance.collection('fieldNotes').add({
      'title': 'Quick note',
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}

class MapWidget extends StatelessWidget {
  const MapWidget({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context) {
    if (token.isEmpty) {
      return const Center(child: Text('Set MAPBOX_ACCESS_TOKEN to view the map.'));
    }

    return MapboxMap(
      accessToken: token,
      styleString: MapboxStyles.OUTDOORS,
      cameraTargetBounds: const CameraTargetBounds.unbounded(),
      initialCameraPosition: const CameraPosition(
        target: LatLng(-1.2921, 36.8219),
        zoom: 10,
      ),
      rotateGesturesEnabled: false,
      compassEnabled: true,
      myLocationEnabled: true,
    );
  }
}
