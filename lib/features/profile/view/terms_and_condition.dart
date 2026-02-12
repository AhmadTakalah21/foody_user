import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

class TermsAndConditionView extends StatelessWidget {
  const TermsAndConditionView({super.key});

  @override
  Widget build(BuildContext context) {
    return const TermsAndConditionScreen();
  }
}

class TermsAndConditionScreen extends StatefulWidget {
  const TermsAndConditionScreen({super.key});

  @override
  State<TermsAndConditionScreen> createState() =>
      _TermsAndConditionfeaturestate();
}

class _TermsAndConditionfeaturestate extends State<TermsAndConditionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 0.0,
        title: Text("terms_and_conditions".tr(), style: bold18Black),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding / 2,
            fixPadding * 2.0, fixPadding * 2.0),
        children: const [
          Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sem maecenas proin nec, turpis iaculiviver ramalesuada lacus.Lorem ipsum dolor sit amet, consectetuadipiscing elit. Sem maecenas proin nec, turpis iaculiviv erramassa malesuada lacus. Lorem ipsum dolor siamet,consectetur adipiscing elit. Sem maecenas proin turpis iaculiviverra massa malesuada lacus.nec, turpis iaculiviverramassal.",
            style: semibold14Grey,
          ),
          heightSpace,
          Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sem maecenas proin nec, turpis iaculiviver ramalesuada lacus.Lorem ipsum dolor sit amet, consectetuadipiscing elit. Sem maecenas proin nec, turpis iaculiviv erramassa malesuada lacus. Lorem ipsum dolor siamet,consectetur adipiscing elit. Sem maecenas proin turpis iaculiviverra massa malesuada lacus.nec, turpis iaculiviverramassal.",
            style: semibold14Grey,
          ),
          heightSpace,
          Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sem maecenas proin nec, turpis iaculiviver ramalesuada lacus.Lorem ipsum dolor sit amet, consectetuadipiscing elit. Sem maecenas proin nec, turpis iaculiviv erramassa malesuada lacus. Lorem ipsum dolor siamet,consectetur adipiscing elit. Sem maecenas proin turpis iaculiviverra massa malesuada lacus.nec, turpis iaculiviverramassal.",
            style: semibold14Grey,
          ),
          heightSpace,
          Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sem maecenas proin nec, turpis iaculiviver ramalesuada lacus.Lorem ipsum dolor sit amet, consectetuadipiscing elit. Sem maecenas proin nec, turpis iaculiviv erramassa malesuada lacus. Lorem ipsum dolor siamet,consectetur adipiscing elit. Sem maecenas proin turpis iaculiviverra massa malesuada lacus.nec, turpis iaculiviverramassal.",
            style: semibold14Grey,
          ),
          heightSpace,
          Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sem maecenas proin nec, turpis iaculiviver ramalesuada lacus.Lorem ipsum dolor sit amet, consectetuadipiscing elit. Sem maecenas proin nec, turpis iaculiviv erramassa malesuada lacus. Lorem ipsum dolor siamet,consectetur adipiscing elit. Sem maecenas proin turpis iaculiviverra massa malesuada lacus.nec, turpis iaculiviverramassal.",
            style: semibold14Grey,
          ),
          heightSpace,
          Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sem maecenas proin nec, turpis iaculiviver ramalesuada lacus.Lorem ipsum dolor sit amet, consectetuadipiscing elit. Sem maecenas proin nec, turpis iaculiviv erramassa malesuada lacus. Lorem ipsum dolor siamet,consectetur adipiscing elit. Sem maecenas proin turpis iaculiviverra massa malesuada lacus.nec, turpis iaculiviverramassal.",
            style: semibold14Grey,
          ),
        ],
      ),
    );
  }
}
