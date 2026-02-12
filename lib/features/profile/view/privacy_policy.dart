import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const PrivacyPolicyScreen();
  }
}

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyfeaturestate();
}

class _PrivacyPolicyfeaturestate extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 0.0,
        title: Text("privacy_policy".tr(), style: bold18Black),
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
        ],
      ),
    );
  }
}
