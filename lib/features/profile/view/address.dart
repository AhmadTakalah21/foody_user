import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/profile/cubit/profile_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_user/global/widgets/main_snack_bar.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import 'package:pn_fl_foody_user/widget/column_builder.dart';

import '../../addNewAddress/view/add_new_address.dart';

abstract class AddressViewCallBacks {
  void onAddAddressTap();
  void onRemoveAddressTap(int addressId);
  void onSetDefaultAddressTap(int addressId);
  void onTryAgainTap();
  Future<void> onRefresh();
}

class AddressView extends StatelessWidget {
  const AddressView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<ProfileCubit>()..getAddresses(),
      child: const AddressScreen(),
    );
  }
}

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _Addressfeaturestate();
}

class _Addressfeaturestate extends State<AddressScreen>
    implements AddressViewCallBacks {
  late final ProfileCubit profileCubit = context.read();

  @override
  void initState() {
    super.initState();
    _loadAddresses();
  }

  Future<void> _loadAddresses() async {
    await profileCubit.getAddresses();
  }

  @override
  void onAddAddressTap() => Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => BlocProvider.value(
        value: profileCubit,
        child: const AddNewAddressScreen(),
      ),
    ),
  ).then((_) {
    profileCubit.getAddresses();
  });


  @override
  void onRemoveAddressTap(int addressId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('confirm_delete'.tr()),
        content: Text('delete_address_confirm'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('cancel'.tr()),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              profileCubit.removeAddress(addressId);
              MainSnackBar.showSuccessMessage(context, "address_removed".tr());
            },
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }

  @override
  void onSetDefaultAddressTap(int addressId) {
    // profileCubit.setDefaultAddress(addressId);
    MainSnackBar.showSuccessMessage(context, "default_address_set".tr());
  }

  @override
  Future<void> onRefresh() async => _loadAddresses();

  @override
  void onTryAgainTap() => _loadAddresses();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 0.0,
        title: Text("addresses".tr(), style: bold18Black),
      ),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding / 2,
              fixPadding * 2.0, fixPadding * 2.0),
          children: [
            addressListContent(),
            const SizedBox(height: 20),
            addNewAddress(),
          ],
        ),
      ),
    );
  }

  Widget emptyListContent(String message) {
    return Column(
      children: [
        Center(
          child: ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(fixPadding * 2.0),
            children: [
              Center(
                child: Image.asset(
                  "assets/icons/empty-location.png",
                  height: 70.0,
                  fit: BoxFit.cover,
                ),
              ),
              heightSpace,
              Text(
                message,
                style: bold18Grey,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget addNewAddress() {
    return GestureDetector(
      onTap: onAddAddressTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: fixPadding, vertical: fixPadding * 1.2),
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Row(
          children: [
            Expanded(
                child: Text("add_address".tr(), style: extrabold14Primary)),
            widthSpace,
            Container(
              height: 20.0,
              width: 20.0,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: primaryColor),
              alignment: Alignment.center,
              child: const Icon(Icons.add, color: whiteColor, size: 18.0),
            )
          ],
        ),
      ),
    );
  }

  Widget addressListContent() {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is AddressesFail) {
          MainSnackBar.showErrorMessage(context, state.error);
        }
      },
      builder: (context, state) {
        if (state is AddressesLoading) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: fixPadding * 2),
            child: LogoLoadingIndicator(),
          );
        } else if (state is AddressesSuccess) {
          return ColumnBuilder(
            itemCount: state.addresses.length,
            itemBuilder: (context, index) {
              final address = state.addresses[index];
              return Container(
                margin: const EdgeInsets.only(bottom: fixPadding * 2.0),
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: boxShadow,
                  border: address.isDefault
                      ? Border.all(color: primaryColor, width: 2)
                      : null,
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(fixPadding),
                      width: double.maxFinite,
                      color: address.isDefault ? primaryColor.withOpacity(0.1) : recColor,
                      child: Row(
                        children: [
                          if (address.isDefault)
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Icon(Icons.check_circle,
                                  color: primaryColor, size: 18),
                            ),
                          Expanded(
                            child: Text(
                              '${address.title} (${address.title.tr()})',
                              style: semibold16Black,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Row(
                            children: [
                              if (!address.isDefault)
                                IconButton(
                                  icon: Icon(Icons.star_outline,
                                      color: Colors.amber),
                                  onPressed: () =>
                                      onSetDefaultAddressTap(address.id),
                                ),
                              IconButton(
                                icon: Image.asset(
                                  "assets/icons/delete-icon.png",
                                  color: lightRedColor,
                                  height: 20.0,
                                  width: 20.0,
                                ),
                                onPressed: () {
                                  profileCubit.removeAddress(address.id);
                                  MainSnackBar.showSuccessMessage(
                                      context, "address_removed".tr());
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(fixPadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(address.address, style: medium14Grey),
                          if (address.phoneNumber != null &&
                              address.phoneNumber!.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 5.0),
                              child: Text(address.phoneNumber!,
                                  style: medium14Black),
                            ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Row(
                              children: [
                                Icon(Icons.location_on,
                                    size: 16, color: Colors.grey),
                                SizedBox(width: 5),
                                Text(
                                  '${address.city}, ${address.region}',
                                  style: medium12Grey,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          );
        } else if (state is AddressesEmpty) {
          return emptyListContent(state.message);
        } else if (state is AddressesFail) {
          return MainErrorWidget(
            error: state.error,
            onTryAgainTap: onTryAgainTap,
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}