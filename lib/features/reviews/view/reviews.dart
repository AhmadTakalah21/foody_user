// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:pn_fl_foody_user/features/reviews/cubit/reviews_cubit.dart';
// import 'package:pn_fl_foody_user/global/di/di.dart';
// import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
// import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
// import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
// import 'package:pn_fl_foody_user/theme/theme.dart';
//
// abstract class ReviewsViewCallBacks {
//   void onBackTap();
//   void onTryAgainTap();
//   Future<void> onRefresh();
// }
//
// class ReviewsView extends StatelessWidget {
//   const ReviewsView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final map =
//         ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
//     final type = map["type"] as String;
//     final id = map["id"] as int;
//     return BlocProvider(
//       create: (context) => get<ReviewsCubit>(),
//       child: ReviewsScreen(type: type, id: id),
//     );
//   }
// }
//
// class ReviewsScreen extends StatefulWidget {
//   const ReviewsScreen({
//     super.key,
//     required this.type,
//     required this.id,
//   });
//
//   final String type;
//   final int id;
//
//   @override
//   State<ReviewsScreen> createState() => _Reviewsfeaturestate();
// }
//
// class _Reviewsfeaturestate extends State<ReviewsScreen>
//     implements ReviewsViewCallBacks {
//   late final ReviewsCubit reviewsCubit = context.read();
//
//   @override
//   void initState() {
//     super.initState();
//     reviewsCubit.getReviews(widget.type, widget.id);
//   }
//
//   @override
//   Future<void> onRefresh() async => onTryAgainTap();
//
//   @override
//   void onTryAgainTap() => reviewsCubit.getReviews(widget.type, widget.id);
//
//   @override
//   void onBackTap() => Navigator.pop(context);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         backgroundColor: whiteColor,
//         centerTitle: false,
//         titleSpacing: 0.0,
//         leading: IconButton(
//           onPressed: onBackTap,
//           icon: const Icon(Icons.west, color: blackColor),
//         ),
//         title: const Text("Reviews", style: bold18Black),
//       ),
//       body: BlocBuilder<ReviewsCubit, ReviewsState>(
//         builder: (context, state) {
//           if (state is ReviewsLoading) {
//             return const LoadingIndicator(color: AppColors.black);
//           } else if (state is ReviewsSuccess) {
//             return RefreshIndicator(
//               onRefresh: onRefresh,
//               child: ListView.builder(
//                 physics: const BouncingScrollPhysics(),
//                 padding: const EdgeInsets.fromLTRB(fixPadding * 2.0,
//                     fixPadding / 2.0, fixPadding * 2.0, fixPadding / 2),
//                 itemCount: state.reviews.length,
//                 itemBuilder: (context, index) {
//                   final review = state.reviews[index];
//                   return Container(
//                     padding: const EdgeInsets.all(fixPadding),
//                     margin: const EdgeInsets.only(bottom: fixPadding * 1.5),
//                     decoration: BoxDecoration(
//                       color: whiteColor,
//                       borderRadius: BorderRadius.circular(10.0),
//                       boxShadow: boxShadow,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Container(
//                               height: 40.0,
//                               width: 40.0,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 image: DecorationImage(
//                                   image: AssetImage(review.image),
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                             widthSpace,
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     review.title,
//                                     style: semibold15Black,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                   heightBox(fixPadding * 0.2),
//                                   Text(
//                                     review.date,
//                                     style: semibold14Grey,
//                                     overflow: TextOverflow.ellipsis,
//                                   )
//                                 ],
//                               ),
//                             ),
//                             widthSpace,
//                             const Icon(
//                               Icons.grade_rounded,
//                               color: yellowColor,
//                               size: 17.0,
//                             ),
//                             width5Space,
//                             Text(
//                               review.rate.toStringAsFixed(1),
//                               style: medium14Black,
//                             )
//                           ],
//                         ),
//                         heightSpace,
//                         Text(review.review, style: medium14Grey)
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             );
//           } else if (state is ReviewsEmpty) {
//             return MainErrorWidget(error: state.message);
//           } else if (state is ReviewsFail) {
//             return MainErrorWidget(
//               error: state.error,
//               onTryAgainTap: onTryAgainTap,
//             );
//           } else {
//             return const SizedBox.shrink();
//           }
//         },
//       ),
//     );
//   }
// }
