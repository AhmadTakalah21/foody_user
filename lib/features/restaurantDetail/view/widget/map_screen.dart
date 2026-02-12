import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../theme/theme.dart';

class FullMapScreen extends StatefulWidget {
  final double lat;
  final double lang;
  final String title;
  final String region;

  const FullMapScreen({
    Key? key,
    required this.lat,
    required this.lang,
    required this.title,
    required this.region,
  }) : super(key: key);

  @override
  State<FullMapScreen> createState() => _FullMapScreenState();
}

class _FullMapScreenState extends State<FullMapScreen> {
  GoogleMapController? mapController;
  late BitmapDescriptor customIcon;

  @override
  void initState() {
    super.initState();
    _loadCustomMarker();
  }

  void _loadCustomMarker() async {
    customIcon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/map_pin.png',
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final LatLng location = LatLng(widget.lat, widget.lang);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Map"),
        backgroundColor: primaryColor,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: location,
          zoom: 16,
        ),
        markers: {
          Marker(
            markerId: const MarkerId("restaurant"),
            position: location,
            icon: customIcon,
            infoWindow: InfoWindow(
              title: widget.title,
              snippet: widget.region,
            ),
          ),
        },
        onMapCreated: (controller) {
          mapController = controller;
        },
        zoomControlsEnabled: true,
        myLocationButtonEnabled: false,
      ),
    );
  }
}
