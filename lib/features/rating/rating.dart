import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/pepicons.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import 'package:pn_fl_foody_user/global/utils/constants.dart';
import 'package:pn_fl_foody_user/features/rating/model/rating_post_model.dart';

import '../../global/di/di.dart';
import '../../global/dio/dio_client.dart';
import 'cubit/states/rating_cubit.dart';

abstract class RatingViewCallBacks {
  void onBackTap();
  void onSelectRate(int index);
  void onChanged(String note);
  void onSubmitted(String note);
  void onSubmitTap();
}

class RatingView extends StatelessWidget {
  const RatingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RatingCubit>(
      create: (context) => get<RatingCubit>(),
      child: const RatingScreen(),
    );
  }
}


class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _Ratingfeaturestate();
}

class _Ratingfeaturestate extends State<RatingScreen>
    implements RatingViewCallBacks {
  int selectedRate = 2;
  String note = "";
  late final RatingCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<RatingCubit>();
  }

  @override
  void onBackTap() => Navigator.pop(context);

  @override
  void onChanged(String value) => note = value;

  @override
  void onSelectRate(int index) => setState(() => selectedRate = index);

  @override
  void onSubmitted(String value) => note = value;

  @override
  void onSubmitTap() {
    final cubit = context.read<RatingCubit>();

    try {
      final model = RatePostModel(
        rateableType: 'restaurant',
        rateableId: 1,
        rating: selectedRate + 1,
        comment: note,
      );

      cubit.submitRating(model);
    } catch (e) {
      debugPrint('Validation error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        backgroundColor: whiteColor,
        titleSpacing: 0.0,
        leading: IconButton(
          onPressed: onBackTap,
          icon: const Icon(Icons.west, color: blackColor),
        ),
        title: const Text("Rating", style: bold18Black),
      ),
      body: BlocListener<RatingCubit, RatingState>(
        listener: (context, state) {
          if (state is RatingSuccess) {
            Navigator.pop(context);
          } else if (state is RatingFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            fixPadding * 2.0,
            fixPadding / 2,
            fixPadding * 2.0,
            fixPadding * 2.0,
          ),
          children: [
            itemInfo(),
            heightSpace,
            ratingContent(),
          ],
        ),
      ),
      bottomNavigationBar: submitButton(),
    );
  }

  Widget submitButton() {
    return GestureDetector(
      onTap: onSubmitTap,
      child: Container(
        margin: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: fixPadding * 2.0,
          vertical: fixPadding * 1.3,
        ),
        width: double.maxFinite,
        color: primaryColor,
        child: const Text(
          "Submit",
          style: bold18White,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget ratingContent() {
    return Container(
      padding: const EdgeInsets.all(fixPadding * 2.0),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: boxShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "What do you think about this restaurant?",
            style: semibold18Black,
            textAlign: TextAlign.center,
          ),
          heightSpace,
          const Text(
            "Your feedback will help us to improve restaurant experience better.",
            style: medium14Grey,
            textAlign: TextAlign.center,
          ),
          heightSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
                  (index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: fixPadding / 2),
                child: GestureDetector(
                  onTap: () => onSelectRate(index),
                  child: Iconify(
                    Pepicons.star_filled,
                    color: selectedRate >= index ? yellowColor : greyD9Color,
                    size: 30.0,
                  ),
                ),
              ),
            ),
          ),
          heightSpace,
          Container(
            height: 100.0,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(10.0),
              boxShadow: boxShadow,
            ),
            child: TextField(
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              textAlignVertical: TextAlignVertical.top,
              expands: true,
              minLines: null,
              maxLines: null,
              style: medium14Black,
              cursorColor: primaryColor,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Enter Note Here",
                hintStyle: medium14Grey,
                contentPadding: EdgeInsets.all(fixPadding),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget itemInfo() {
    return Container(
      padding: const EdgeInsets.all(fixPadding),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: boxShadow,
      ),
      child: Row(
        children: [
          Container(
            height: 65.0,
            width: 65.0,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              image: DecorationImage(
                image: cubit.restaurantImage != null
                    ? NetworkImage('$storagePath${cubit.restaurantImage!}')
                    : const AssetImage("assets/home/restaurant-6.png") as ImageProvider,
                fit: BoxFit.cover,
              ),
            ),
          ),
          widthSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cubit.restaurantName,
                  style: semibold16Black,
                  overflow: TextOverflow.ellipsis,
                ),
                height5Space,
                Text(
                  cubit.restaurantAddress,
                  style: medium14Grey,
                  overflow: TextOverflow.ellipsis,
                ),
                height5Space,
                const Row(
                  children: [
                    Icon(Icons.grade_rounded, color: yellowColor, size: 17.0),
                    width5Space,
                    Expanded(
                      child: Text(
                        "5.0 (200)",
                        style: medium14Black,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
