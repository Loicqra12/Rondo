import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rondo_mobile/core/theme/app_colors.dart';
import 'package:rondo_mobile/features/story/story_viewer_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rondo_mobile/features/events/event_provider.dart';

class VibeMapScreen extends ConsumerStatefulWidget {
  const VibeMapScreen({super.key});

  @override
  ConsumerState<VibeMapScreen> createState() => _VibeMapScreenState();
}

class _VibeMapScreenState extends ConsumerState<VibeMapScreen> {
  GoogleMapController? _mapController;
  String? _mapStyle;

  // Abidjan Coordinates
  static const CameraPosition _abidjan = CameraPosition(
    target: LatLng(5.3600, -4.0083),
    zoom: 13,
  );

  @override
  void initState() {
    super.initState();
    _loadMapStyle();
  }

  Future<void> _loadMapStyle() async {
    try {
      _mapStyle = await rootBundle.loadString('assets/map_style.json');
      _mapController?.setMapStyle(_mapStyle);
    } catch (e) {
      debugPrint('Error loading map style: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final eventsAsync = ref.watch(eventsProvider);

    return Scaffold(
      backgroundColor: AppColors.black,
      body: eventsAsync.when(
        data: (events) {
          final markers = events.map((event) {
            final coords = event['location']['coordinates'];
            // MongoDB GeoJSON is [long, lat], Google Maps is (lat, long)
            final position = LatLng(coords[1], coords[0]); 
            
            return Marker(
              markerId: MarkerId(event['_id']),
              position: position,
              icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
              infoWindow: InfoWindow(title: event['title']),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const StoryViewerScreen()),
                );
              },
            );
          }).toSet();

          return GoogleMap(
            initialCameraPosition: _abidjan,
            onMapCreated: (GoogleMapController controller) {
              _mapController = controller;
              if (_mapStyle != null) {
                _mapController!.setMapStyle(_mapStyle);
              }
            },
            markers: markers,
            myLocationEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            compassEnabled: false,
          );
        },
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (err, stack) => Center(child: Text('Erreur: $err', style: const TextStyle(color: Colors.white))),
      ),
    );
  }
}
