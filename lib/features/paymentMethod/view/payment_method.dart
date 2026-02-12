import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

abstract class PaymentMethodViewCallBacks {
  void onSelectPaymentMethod(int index);
  void onButtonTap(int isForShow);
}

class PaymentMethodView extends StatelessWidget {
  const PaymentMethodView({super.key});

  @override
  Widget build(BuildContext context) {
    return const PaymentMethodScreen();
  }
}

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodfeaturestate();
}

class _PaymentMethodfeaturestate extends State<PaymentMethodScreen>
    implements PaymentMethodViewCallBacks {
  final paymentMethodList = [
    {
      "image": "assets/paymentMethod/creditcard.png",
      "title": "Credit card",
    },
    {
      "image": "assets/paymentMethod/paypal.png",
      "title": "Paypal",
    },
    {
      "image": "assets/paymentMethod/google-pay.png",
      "title": "Google pay",
    },
    {
      "image": "assets/paymentMethod/cash.png",
      "title": "Cash on delivery",
    },
    {
      "image": "assets/paymentMethod/wallet.png",
      "title": "Wallet",
    },
  ];

  int selectedIndex = 0;

  @override
  void onButtonTap(int isForShow) {
    Navigator.pushNamed(context, '/creditcard', arguments: isForShow);
  }

  @override
  void onSelectPaymentMethod(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isForShow = ModalRoute.of(context)?.settings.arguments as int;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 0.0,
        title: Text(
          isForShow == 1 ? "payment_methods".tr() : "select_method".tr(),
          style: bold18Black,
        ),
      ),
      body: paymentListContent(),
      bottomNavigationBar: isForShow == 1
          ? buttonWiget("add_method".tr(), isForShow)
          : amountAndContinueButton(isForShow),
    );
  }

  Widget paymentListContent() {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(
          top: fixPadding / 2, right: fixPadding * 2.0, left: fixPadding * 2.0),
      itemCount: paymentMethodList.length,
      itemBuilder: (context, index) {
        final paymentMethod = paymentMethodList[index];
        return GestureDetector(
          onTap: () => onSelectPaymentMethod(index),
          child: Container(
            padding: const EdgeInsets.all(fixPadding),
            margin: const EdgeInsets.only(bottom: fixPadding * 2.0),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(10.0),
              boxShadow: boxShadow,
            ),
            child: Row(
              children: [
                Container(
                  height: 30.0,
                  width: 30.0,
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  alignment: Alignment.center,
                  child: Image.asset(
                    paymentMethod['image'].toString(),
                    height: 20.0,
                    width: 20.0,
                    fit: BoxFit.contain,
                  ),
                ),
                widthSpace,
                Expanded(
                  child: Text(
                    paymentMethod['title'].toString(),
                    style: medium16Black,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                widthSpace,
                Container(
                  height: 20.0,
                  width: 20.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: selectedIndex == index
                        ? Border.all(color: primaryColor, width: 6.0)
                        : Border.all(color: greyD9Color, width: 2.0),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget amountAndContinueButton(int isForShow) {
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
        buttonWiget("Continue", isForShow)
      ],
    );
  }

  Widget buttonWiget(String title, int isForShow) {
    return GestureDetector(
      onTap: () => onButtonTap(isForShow),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: fixPadding * 2.0, vertical: fixPadding * 1.3),
        width: double.maxFinite,
        color: primaryColor,
        child: Text(
          title,
          style: bold18White,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
