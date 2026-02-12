import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/profile/cubit/profile_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import 'package:pn_fl_foody_user/widget/column_builder.dart';

abstract class SelectDeliveryAddressViewCallBacks {
  void onAddressSelected(int index);
  void onAddAddressTap();
  void onProceedToCheckoutTap();
  void onBackTap();
}

class SelectDeliveryAddressView extends StatelessWidget {
  const SelectDeliveryAddressView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<ProfileCubit>(),
      child: const SelectDeliveryAddressScreen(),
    );
  }
}

class SelectDeliveryAddressScreen extends StatefulWidget {
  const SelectDeliveryAddressScreen({super.key});

  @override
  State<SelectDeliveryAddressScreen> createState() =>
      _SelectDeliveryAddressfeaturestate();
}

class _SelectDeliveryAddressfeaturestate
    extends State<SelectDeliveryAddressScreen>
    implements SelectDeliveryAddressViewCallBacks {
  late final ProfileCubit profileCubit = context.read();

  @override
  void initState() {
    super.initState();
    profileCubit.getAddresses();
  }

  @override
  void onAddressSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  void onAddAddressTap() {
     Navigator.pushNamed(context, '/addNewAddress');
  }

  @override
  void onProceedToCheckoutTap() {
    Navigator.pushNamed(context, '/paymentMethod', arguments: 0);
  }

  @override
  void onBackTap() {
    Navigator.pop(context);
  }

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 0.0,
        leading: IconButton(
          onPressed: onBackTap,
          icon: const Icon(
            Icons.west,
            color: blackColor,
          ),
        ),
        title: const Text(
          "Select Delivery Address",
          style: bold18Black,
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding / 2,
            fixPadding * 2.0, fixPadding * 2.0),
        children: [
          addressListContent(),
          addNewAddress(),
        ],
      ),
      bottomNavigationBar: amountAndProceedToCheckOut(),
    );
  }

  Widget amountAndProceedToCheckOut() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Padding(
          padding: EdgeInsets.all(fixPadding * 2.0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  "Amount Payable",
                  style: bold18Black,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              widthSpace,
              Text(
                "\$72.00",
                style: bold18Black,
              )
            ],
          ),
        ),
        GestureDetector(
          onTap: onProceedToCheckoutTap,
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: fixPadding * 2.0, vertical: fixPadding * 1.3),
            width: double.maxFinite,
            color: primaryColor,
            child: const Text(
              "Proceed To Checkout",
              style: bold18White,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        )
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
            const Expanded(
              child: Text(
                "Add New Address",
                style: extrabold14Primary,
              ),
            ),
            widthSpace,
            Container(
              height: 20.0,
              width: 20.0,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: primaryColor),
              alignment: Alignment.center,
              child: const Icon(
                Icons.add,
                color: whiteColor,
                size: 18.0,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget addressListContent() {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is AddressesLoading) {
          return const LoadingIndicator(color: AppColors.black);
        } else if (state is AddressesSuccess) {
          return ColumnBuilder(
            itemCount: state.addresses.length,
            itemBuilder: (context, index) {
              final address = state.addresses[index];
              return GestureDetector(
                onTap: () => onAddressSelected(index),
                child: Container(
                  margin: const EdgeInsets.only(bottom: fixPadding * 2.0),
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(10.0),
                    boxShadow: boxShadow,
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(fixPadding),
                        width: double.maxFinite,
                        color: recColor,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                address.title,
                                style: semibold16Black,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            widthSpace,
                            Container(
                              height: 20.0,
                              width: 20.0,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: whiteColor,
                                border: Border.all(
                                  color: primaryColor,
                                  width: selectedIndex == index ? 6.0 : 2.0,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(fixPadding),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              address.address,
                              style: medium14Grey,
                            ),
                            height5Space,
                            Text(
                              address.phoneNumber,
                              style: medium14Black,
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        } else if (state is AddressesEmpty) {
          return emptyListContent(state.message);
        } else if (state is AddressesFail) {
          return MainErrorWidget(
            error: state.error,
            onTryAgainTap: () {
              // TODO implement
            },
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  emptyListContent(String message) {
    return Column(
      children: [
        Center(
          child: ListView(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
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
}
