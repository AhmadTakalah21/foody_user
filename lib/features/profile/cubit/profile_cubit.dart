import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/profile/model/add_address/add_address_post_model.dart';
import 'package:pn_fl_foody_user/features/profile/model/ask_help_model/ask_help_model.dart';
import 'package:pn_fl_foody_user/features/profile/model/edit_profile_model/edit_profile_model.dart';
import 'package:pn_fl_foody_user/features/profile/service/profile_service.dart';
import 'package:pn_fl_foody_user/features/profile/model/address_model/address_model.dart';


part 'states/edit_profile_state.dart';
part 'states/ask_for_help_state.dart';
part 'states/profile_state.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this.profileService) : super(ProfileInitial());
  final ProfileService profileService;

  EditProfileModel editProfileModel = const EditProfileModel();
  AskHelpModel askHelpModel = const AskHelpModel();
  XFile? image;
  List<AddressModel> addresses = [];

  void setName(String name) {
    editProfileModel = editProfileModel.copyWith(name: name);
  }

  void setEmail(String email) {
    editProfileModel = editProfileModel.copyWith(email: email);
  }

  void setPhone(String phone) {
    editProfileModel = editProfileModel.copyWith(phone: phone);
  }

  Future<void> setImage(String type) async {
    if (type == "remove") {
      this.image = null;
      return;
    }
    final picker = ImagePicker();
    final source = type == "camera" ? ImageSource.camera : ImageSource.gallery;
    final image = await picker.pickImage(source: source);
    this.image = image;
  }

  void setHelpName(String name) {
    askHelpModel = askHelpModel.copyWith(name: name);
  }

  void setHelpEmail(String email) {
    askHelpModel = askHelpModel.copyWith(email: email);
  }

  void setHelpMessage(String message) {
    askHelpModel = askHelpModel.copyWith(message: message);
  }

  Future<void> editProfile() async {
    emit(EditProfileLoading());
    try {
      await profileService.editProfile(editProfileModel, image: image);
      if (isClosed) return;
      emit(EditProfileSuccess("profile_edited"));
    } catch (e) {
      emit(EditProfileFail(e.toString()));
    }
  }

  Future<void> getAddresses() async {
    emit(AddressesLoading());
    try {
      final apiResponse = await profileService.getAddresses();
      addresses = apiResponse;

      if (isClosed) return;

      if (addresses.isEmpty) {
        emit(AddressesEmpty("no_addresses"));
      } else {
        emit(AddressesSuccess(addresses));
      }
    } catch (e) {
      emit(AddressesFail(e.toString()));
    }
  }

  Future<void> addAddress({
    required String city,
    required String region,
    required String lat,
    required String lang,
    required String type,
  }) async {
    emit(AddressesLoading());

    try {
      final newAddress = AddressCreateRequest(
        city: city,
        region: region,
        lat: lat,
        lang: lang,
        type: type,
      );

      debugPrint("📤 Sending new address: ${newAddress.toJson()}");

      await profileService.createAddress(newAddress);

      debugPrint("✅ Address created successfully");

      final updatedList = await profileService.getAddresses();

      if (updatedList.isEmpty) {
        emit(AddressesEmpty("No addresses found."));
      } else {
        emit(AddressesSuccess(updatedList.cast<AddressModel>()));
      }
    } catch (e, stackTrace) {
      debugPrint("❌ Add address error: $e");
      debugPrintStack(stackTrace: stackTrace);
      emit(AddressesFail("Failed to add address. Please try again later."));
    }
  }






  Future<void> removeAddress(int addressId) async {
    emit(AddressesLoading());
    try {
      await profileService.deleteAddress(addressId);
      await getAddresses();
    } catch (e) {
      emit(AddressesFail(e.toString()));
    }
  }

  // Future<void> setDefaultAddress(int addressId) async {
  //   emit(AddressesLoading());
  //   try {
  //     await profileService.setDefaultAddress(addressId);
  //     await getAddresses(); // إعادة تحميل العناوين بعد التحديث
  //   } catch (e) {
  //     emit(AddressesFail(e.toString()));
  //   }
  // }

  Future<void> askForHelp() async {
    emit(AskForHelpLoading());
    try {
      await profileService.askForHelp(askHelpModel);
      if (isClosed) return;
      emit(AskForHelpSuccess("report_sent"));
    } catch (e) {
      emit(AskForHelpFail(e.toString()));
    }
  }

  Future<void> confirmOrder(int addressId) async {
    emit(OrderPlacing());

    try {
      await profileService.storeOrder(addressId);
      emit(OrderSuccess());
    } catch (e) {
      emit(OrderFailed("Something went wrong. Please try again."));
    }
  }

}