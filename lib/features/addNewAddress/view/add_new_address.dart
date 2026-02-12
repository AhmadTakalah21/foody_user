import 'dart:async';
import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/mdi.dart';
import 'package:pn_fl_foody_user/features/profile/cubit/profile_cubit.dart';
import 'package:pn_fl_foody_user/global/widgets/main_snack_bar.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

class AddNewAddressScreen extends StatefulWidget {
  const AddNewAddressScreen({super.key});

  @override
  State<AddNewAddressScreen> createState() => _AddNewAddressScreenState();
}

class _AddNewAddressScreenState extends State<AddNewAddressScreen> {
  final addressController = TextEditingController();
  final Completer<GoogleMapController> _mapController = Completer();

  final List<Map<String, String>> addressTypeList = [
    {"image": "assets/icons/home.png", "title": "home"},
    {"image": "assets/icons/office.png", "title": "office"},
    {"image": "assets/icons/globe.png", "title": "other"},
  ];

  int selectedType = 0;
  Map<String, Marker> markers = {};
  LatLng? selectedLatLng;
  BitmapDescriptor? customMarker;

  String? cityName;
  String? regionName;

  ProfileCubit get profileCubit => context.read<ProfileCubit>();

  @override
  void initState() {
    super.initState();

    _loadCustomMarker().then((_) {
      debugPrint("✅ Custom marker loaded");
      _initializeMapAndLocation();
    });
  }

  Future<void> _loadCustomMarker() async {
    customMarker = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/restaurantDetail/map-marker.png',
    );
  }

  Future<void> _initializeMapAndLocation() async {
    try {
      await _mapController.future;

      if (!await Geolocator.isLocationServiceEnabled()) {
        MainSnackBar.showErrorMessage(context, "location_services_disabled".tr());
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();
        if (permission != LocationPermission.always && permission != LocationPermission.whileInUse) {
          MainSnackBar.showErrorMessage(context, "location_permission_denied".tr());
          return;
        }
      }

      final position = await Geolocator.getCurrentPosition();
      final latLng = LatLng(position.latitude, position.longitude);
      await _moveMapTo(latLng);
      await _setMarkerAndAddress(latLng);
    } catch (_) {
      MainSnackBar.showErrorMessage(context, "error_retrieving_location".tr());
    }
  }

  Future<void> _moveMapTo(LatLng latLng) async {
    final controller = await _mapController.future;
    controller.animateCamera(CameraUpdate.newLatLngZoom(latLng, 16));
  }

  void _setCityAndRegion(String city, String region) {
    cityName = city;
    regionName = region;
  }

  Future<void> _setMarkerAndAddress(LatLng latLng) async {
    if (customMarker == null) {
      debugPrint("❌ customMarker is null");
      return;
    }

    try {
      final url = Uri.parse('https://nominatim.openstreetmap.org/reverse?lat=${latLng.latitude}&lon=${latLng.longitude}&format=json');
      final response = await http.get(url, headers: {'User-Agent': 'flutter-app'});

      if (response.statusCode != 200) {
        throw Exception("Failed to fetch address");
      }

      final data = json.decode(response.body);
      final displayName = data['display_name'] as String? ?? '';

      debugPrint("📍 Address detected: $displayName");

      // استخراج المدينة والمنطقة
      final parts = displayName.split(',');
      final city = parts.length >= 3 ? parts[parts.length - 4].trim() : '';
      final region = parts.length >= 2 ? parts[parts.length - 3].trim() : '';
      _setCityAndRegion(city, region);

      setState(() {
        selectedLatLng = latLng;
        addressController.text = displayName;
        markers = {
          'selected': Marker(
            markerId: const MarkerId('selected'),
            position: latLng,
            icon: customMarker!,
          ),
        };
      });
    } catch (e) {
      debugPrint("❌ Error retrieving address: $e");
      MainSnackBar.showErrorMessage(context, "failed_to_retrieve_address".tr());
    }
  }

  Future<void> _submitAddress() async {
    if (selectedLatLng == null || addressController.text.trim().isEmpty) {
      debugPrint("❌ Address or coordinates missing");
      MainSnackBar.showErrorMessage(context, "select_location_on_map".tr());
      return;
    }

    if ((cityName?.isEmpty ?? true) || (regionName?.isEmpty ?? true)) {
      MainSnackBar.showErrorMessage(context, "invalid_address_data".tr());
      return;
    }

    try {
      debugPrint("📤 Sending new address: {city: $cityName, region: $regionName, lat: ${selectedLatLng!.latitude}, lang: ${selectedLatLng!.longitude}, type: ${addressTypeList[selectedType]['title']!}}");

      await profileCubit.addAddress(
        city: cityName!,
        region: regionName!,
        lat: selectedLatLng!.latitude.toString(),
        lang: selectedLatLng!.longitude.toString(),
        type: addressTypeList[selectedType]['title']!,
      );

      if (!mounted) return;

      MainSnackBar.showSuccessMessage(context, "address_added_success".tr());
      Navigator.pop(context);
    } catch (e) {
      debugPrint("❌ Failed to submit address: $e");
      MainSnackBar.showErrorMessage(context, "add_address_failed".tr());
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("add_new_address".tr(), style: bold18Black),
        backgroundColor: whiteColor,
        leading: IconButton(
          icon: const Icon(Icons.west, color: blackColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: (controller) => _mapController.complete(controller),
            initialCameraPosition: const CameraPosition(
              target: LatLng(51.5, 0.0),
              zoom: 10,
            ),
            markers: markers.values.toSet(),
            onTap: _setMarkerAndAddress,
            myLocationButtonEnabled: true,
            myLocationEnabled: true,
          ),
          _buildBottomSheet(size),
        ],
      ),
    );
  }

  Widget _buildBottomSheet(Size size) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        decoration: BoxDecoration(color: whiteColor, boxShadow: boxShadow),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _addressField(),
            const SizedBox(height: 12),
            _addressTypeSelector(),
            const SizedBox(height: 16),
            _saveButton(),
          ],
        ),
      ),
    );
  }

  Widget _addressField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: fixPadding * 1.5),
      child: TextField(
        controller: addressController,
        readOnly: true,
        decoration: InputDecoration(
          hintText: "enter_or_pick_address".tr(),
          hintStyle: medium16Grey,
          prefixIcon: IconButton(
            icon: const Iconify(Mdi.map_marker, size: 24, color: primaryColor),
            onPressed: _initializeMapAndLocation,
          ),
          filled: true,
          fillColor: whiteColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _addressTypeSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: fixPadding * 1.5),
      child: Row(
        children: List.generate(addressTypeList.length, (index) {
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selectedType = index),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: fixPadding / 2),
                padding: const EdgeInsets.all(fixPadding),
                decoration: BoxDecoration(
                  color: selectedType == index ? primaryColor : whiteColor,
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: boxShadow,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(addressTypeList[index]["image"]!, height: 20, width: 20),
                    const SizedBox(width: 8),
                    Text(
                      addressTypeList[index]["title"]!.tr(),
                      style: selectedType == index ? bold16White : medium16Black,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _saveButton() {
    return GestureDetector(
      onTap: _submitAddress,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: fixPadding * 1.3),
        color: primaryColor,
        child: Text("save".tr(), textAlign: TextAlign.center, style: bold18White),
      ),
    );
  }
}