import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/profile/cubit/profile_cubit.dart';
import 'package:pn_fl_foody_user/features/profile/model/ask_help_model/ask_help_model.dart';
import 'package:pn_fl_foody_user/features/profile/model/edit_profile_model/edit_profile_model.dart';
import 'package:pn_fl_foody_user/global/dio/dio_client.dart';
import '../model/address_model/address_model.dart';
import '../model/add_address/add_address_post_model.dart';
import '../model/profile_response/profile_model.dart';


part 'profile_service_imp.dart';

abstract class ProfileService {
  Future<void> editProfile(
    EditProfileModel editProfileModel, {
    required XFile? image,
  });

  Future<List<AddressModel>> getAddresses();
  Future<void> createAddress(AddressCreateRequest request);
  Future<void> deleteAddress(int addressId);
  Future<void> askForHelp(AskHelpModel askHelpModel);
  Future<void> storeOrder(int addressId);

}
