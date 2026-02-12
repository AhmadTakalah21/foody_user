part of 'profile_service.dart';

@Injectable(as: ProfileService)
class ProfileServiceImp implements ProfileService {
  final dio = DioClient();

  Future<ProfileResponse> getProfile() async {
    try {
      final response = await dio.get("profile");
      return ProfileResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> editProfile(EditProfileModel editProfileModel, {
    required XFile? image,
  }) async {
    try {
      final map = editProfileModel.toJson();
      if (image != null) {
        map['image'] = await MultipartFile.fromFile(
          image.path,
          filename: image.name,
        );
      }

      await dio.post("/edit_profile", data: FormData.fromMap(map));
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> askForHelp(AskHelpModel askHelpModel) async {
    try {
      await dio.post(
        "/help_and_support",
        data: FormData.fromMap(
          askHelpModel.toJson(),
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<AddressModel>> getAddresses() async {
    try {
      final response = await dio.get("/address/index");
      return (response.data['data'] as List)
          .map((json) => AddressModel.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> createAddress(AddressCreateRequest request) async {
    try {
      final body = request.toJson();
      debugPrint("📤 Sending address data: $body");

      final response = await dio.post(
        "/address/create",
        data: body,
        options: Options(contentType: Headers.jsonContentType),
      );

      if (response.statusCode != 200 || response.data['status'] != true) {
        throw Exception("Failed to create address: ${response.data['message']}");
      }
    } catch (e, stackTrace) {
      debugPrint("❌ Error in createAddress: $e");
      debugPrint("📍 StackTrace: $stackTrace");
      rethrow;
    }
  }



  @override
  Future<void> deleteAddress(int addressId) async {
    try {
      await dio.delete("/address/delete/$addressId");
    } catch (e) {
      rethrow;
    }
  }
  @override
  Future<void> storeOrder(int addressId) async {
    try {
      final body = {
        "address_id": addressId,
      };

      debugPrint("📤 Sending order request with address_id: $addressId");

      final response = await dio.post(
        "/order/store",
        data: body,
        options: Options(contentType: Headers.jsonContentType),
      );

      if (response.statusCode != 200 || response.data['status'] != true) {
        throw Exception("Order failed: ${response.data['message']}");
      }

      debugPrint("✅ Order stored successfully.");
    } catch (e, stackTrace) {
      debugPrint("❌ Error in storeOrder: $e");
      debugPrint("📍 StackTrace: $stackTrace");
      rethrow;
    }
  }

}