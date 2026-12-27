import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:vlr/controllers/business_onboarding_controller.dart';

class StoreLocationForm extends StatefulWidget {
  final BusinessOnBoardingController busOnBoaController;

  const StoreLocationForm({
    super.key,
    required this.busOnBoaController,
  });

  @override
  State<StoreLocationForm> createState() => _StoreLocationFormState();
}

class _StoreLocationFormState extends State<StoreLocationForm> {
  late final MapController _mapController;

  LatLng? _selectedLocation;
  bool _isGettingLocation = false;

  // Default map center: Pune.
  static const LatLng _defaultLocation = LatLng(
    18.5204,
    73.8567,
  );

  @override
  void initState() {
    super.initState();

    _mapController = MapController();

    final lat = widget.busOnBoaController.storeLatitude;
    final lng = widget.busOnBoaController.storeLongitude;

    if (lat != null && lng != null) {
      _selectedLocation = LatLng(lat, lng);
    }
  }

  void _selectLocation(LatLng location, {bool moveMap = false}) {
    setState(() {
      _selectedLocation = location;
    });

    widget.busOnBoaController.storeLatitude = location.latitude;
    widget.busOnBoaController.storeLongitude = location.longitude;

    widget.busOnBoaController.update();

    if (moveMap) {
      _mapController.move(location, 16);
    }
  }

  Future<void> _useCurrentLocation() async {
    if (_isGettingLocation) return;

    setState(() => _isGettingLocation = true);

    try {
      // Native platform permission handling.
      // On Web, the browser handles the location permission prompt.
      if (!kIsWeb) {
        final serviceEnabled = await Geolocator.isLocationServiceEnabled();

        if (!serviceEnabled) {
          throw Exception('Please enable your device location service.');
        }

        LocationPermission permission = await Geolocator.checkPermission();

        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }

        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          throw Exception('Location permission was denied.');
        }
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );

      final location = LatLng(
        position.latitude,
        position.longitude,
      );

      if (!mounted) return;

      _selectLocation(location, moveMap: true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isGettingLocation = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final initialLocation = _selectedLocation ?? _defaultLocation;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Store Location',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          'Select your store location on the map.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontSize: 12,
          ),
        ),

        const SizedBox(height: 12),

        // Map container
        Container(
          height: 380,
          width: double.infinity,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: colorScheme.outlineVariant,
            ),
          ),
          child: Stack(
            children: [
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: initialLocation,
                  initialZoom: _selectedLocation == null ? 12 : 16,
                  maxZoom: 19,

                  // Select location by tapping anywhere on the map.
                  onTap: (tapPosition, point) {
                    _selectLocation(point);
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.urbiyo.vendor_admin_panel',
                  ),

                  // Selected location marker.
                  if (_selectedLocation != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: _selectedLocation!,
                          width: 50,
                          height: 55,
                          child: Icon(
                            Icons.location_pin,
                            color: colorScheme.error,
                            size: 48,
                          ),
                        ),
                      ],
                    ),

                  // Required map attribution.
                  ExpandableAttributionLayer(
                    expandedBuilder: (context) {
                      return const Text(
                        '© OpenStreetMap contributors',
                        style: TextStyle(fontSize: 11),
                      );
                    },
                  ),
                ],
              ),

              // Current location button.
              Positioned(
                right: 12,
                top: 12,
                child: Material(
                  color: colorScheme.surface,
                  elevation: 3,
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: _isGettingLocation ? null : _useCurrentLocation,
                    child: Padding(
                      padding: const EdgeInsets.all(11),
                      child: _isGettingLocation
                          ? SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colorScheme.primary,
                              ),
                            )
                          : Icon(
                              Icons.my_location,
                              size: 23,
                              color: colorScheme.primary,
                            ),
                    ),
                  ),
                ),
              ),

              // Map instructions.
              Positioned(
                left: 12,
                top: 12,
                right: 65,
                child: IgnorePointer(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surface.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Tap on the map to select your store',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // // Selected location information.
        // if (_selectedLocation != null)
        //   Container(
        //     padding: const EdgeInsets.all(12),
        //     decoration: BoxDecoration(
        //       color: colorScheme.primaryContainer.withValues(alpha: 0.35),
        //       borderRadius: BorderRadius.circular(10),
        //       border: Border.all(
        //         color: colorScheme.outlineVariant,
        //       ),
        //     ),
        //     child: Row(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       children: [
        //         Icon(
        //           Icons.location_on_outlined,
        //           color: colorScheme.primary,
        //         ),
        //         const SizedBox(width: 8),
        //         Expanded(
        //           child: Column(
        //             crossAxisAlignment: CrossAxisAlignment.start,
        //             children: [
        //               Text(
        //                 'Selected Store Location',
        //                 style: theme.textTheme.bodyMedium?.copyWith(
        //                   fontWeight: FontWeight.w600,
        //                 ),
        //               ),
        //               const SizedBox(height: 4),
        //               Text(
        //                 'Latitude: ${_selectedLocation!.latitude.toStringAsFixed(6)}',
        //                 style: theme.textTheme.bodySmall,
        //               ),
        //               Text(
        //                 'Longitude: ${_selectedLocation!.longitude.toStringAsFixed(6)}',
        //                 style: theme.textTheme.bodySmall,
        //               ),
        //             ],
        //           ),
        //         ),
        //         Icon(
        //           Icons.check_circle,
        //           color: colorScheme.primary,
        //         ),
        //       ],
        //     ),
        //   )
        // else
        //   Text(
        //     'No location selected yet.',
        //     style: theme.textTheme.bodySmall?.copyWith(
        //       color: colorScheme.error,
        //     ),
        //   ),

        const SizedBox(height: 8),

        Text(
          'Recommended: Select the exact entrance or delivery location of your store.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
