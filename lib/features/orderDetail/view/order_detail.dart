// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:iconify_flutter/iconify_flutter.dart';
// import 'package:iconify_flutter/icons/carbon.dart';
// import 'package:pn_fl_foody_user/features/bottom_bar.dart';
// import 'package:pn_fl_foody_user/features/orderDetail/cubit/order_details_cubit.dart';
// import 'package:pn_fl_foody_user/features/orders/cubit/orders_cubit.dart';
// import 'package:pn_fl_foody_user/global/di/di.dart';
// import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
// import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
// import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
// import 'package:pn_fl_foody_user/theme/theme.dart';
//
// abstract class OrderDetailViewCallBacks {
//   void onBackTap();
//   void onTrackOrderTap();
//   void onReOrderTap();
//   void onRatingTap();
//   void onTryAgainTap();
// }
//
// class OrderDetailView extends StatelessWidget {
//   const OrderDetailView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final order = ModalRoute.of(context)?.settings.arguments as OrderModel;
//     return BlocProvider(
//       create: (context) => get<OrderDetailsCubit>(),
//       child: OrderDetailScreen(order: order),
//     );
//   }
// }
//
// class OrderDetailScreen extends StatefulWidget {
//   const OrderDetailScreen({super.key, required this.order});
//
//   final OrderModel order;
//
//   @override
//   State<OrderDetailScreen> createState() => _OrderDetailfeaturestate();
// }
//
// class _OrderDetailfeaturestate extends State<OrderDetailScreen>
//     implements OrderDetailViewCallBacks {
//   late final OrderDetailsCubit orderDetailsCubit = context.read();
//   GoogleMapController? mapController;
//
//   List<Marker> allMarkers = [];
//
//   static const CameraPosition _currentPosition =
//       CameraPosition(target: LatLng(51.497351, -0.127758), zoom: 14);
//
//   @override
//   void initState() {
//     super.initState();
//     orderDetailsCubit.getOrderDetails(widget.order.id);
//   }
//
//   @override
//   void onBackTap() {
//     Navigator.pop(context);
//   }
//
//   @override
//   void onTrackOrderTap() {
//     Navigator.pushNamed(context, '/trackOrder');
//   }
//
//   @override
//   void onRatingTap() {
//     Navigator.pushNamed(context, '/rating');
//   }
//
//   @override
//   void onReOrderTap() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const BottomBar(index: 3),
//       ),
//     );
//   }
//
//   @override
//   void onTryAgainTap() => orderDetailsCubit.getOrderDetails(widget.order.id);
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.sizeOf(context);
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
//         title: const Text("Order Detail", style: bold18Black),
//       ),
//       body: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
//         builder: (context, state) {
//           if (state is OrderDetailsLoading) {
//             return const LoadingIndicator(color: AppColors.black);
//           } else if (state is OrderDetailsSuccess) {
//             final orderDetails = state.orderDetails;
//             return ListView(
//               physics: const BouncingScrollPhysics(),
//               padding: const EdgeInsets.fromLTRB(fixPadding * 2.0,
//                   fixPadding / 2, fixPadding * 2.0, fixPadding * 2.0),
//               children: [
//                 orderInfo(widget.order, size),
//                 heightSpace,
//                 heightSpace,
//                 orderItemsAndPriceDetail(orderDetails),
//                 heightSpace,
//                 heightSpace,
//                 deliverTo(orderDetails),
//               ],
//             );
//           } else if (state is OrderDetailsFail) {
//             return MainErrorWidget(
//               error: state.error,
//               onTryAgainTap: onTryAgainTap,
//             );
//           } else {
//             return const SizedBox.shrink();
//           }
//         },
//       ),
//       bottomNavigationBar: widget.order.status == "Ordered"
//           ? Row(
//               children: [
//                 Expanded(child: buttonWidget("Rating", onRatingTap)),
//                 widthBox(fixPadding * 0.3),
//                 Expanded(child: buttonWidget("Re-Order", onReOrderTap)),
//               ],
//             )
//           : buttonWidget("Track Order", onTrackOrderTap),
//     );
//   }
//
//   Widget buttonWidget(String title, Function() onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.all(fixPadding * 1.3),
//         width: double.maxFinite,
//         color: primaryColor,
//         child: Text(
//           title,
//           style: bold18White,
//           textAlign: TextAlign.center,
//           overflow: TextOverflow.ellipsis,
//         ),
//       ),
//     );
//   }
//
//   deliverTo(OrderDetailsModel orderDetails) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("Deliver To", style: bold16Black),
//         heightSpace,
//         height5Space,
//         Container(
//           padding: const EdgeInsets.all(fixPadding),
//           width: double.maxFinite,
//           decoration: BoxDecoration(
//             color: whiteColor,
//             borderRadius: BorderRadius.circular(10.0),
//             boxShadow: boxShadow,
//           ),
//           child: Row(
//             children: [
//               Container(
//                 clipBehavior: Clip.hardEdge,
//                 height: 80.0,
//                 width: 80.0,
//                 decoration: BoxDecoration(
//                   color: whiteColor,
//                   boxShadow: boxShadow,
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 child: GoogleMap(
//                   initialCameraPosition: _currentPosition,
//                   markers: Set.from(allMarkers),
//                   onMapCreated: mapCreated,
//                   zoomControlsEnabled: false,
//                 ),
//               ),
//               widthSpace,
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         const Iconify(
//                           Carbon.location,
//                           color: greyColor,
//                           size: 18.0,
//                         ),
//                         width5Space,
//                         Expanded(
//                           child: Text(
//                             orderDetails.address,
//                             style: semibold14Black,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ],
//                     ),
//                     heightSpace,
//                     Row(
//                       children: [
//                         const Iconify(Carbon.user,
//                             color: greyColor, size: 18.0),
//                         width5Space,
//                         Expanded(
//                           child: Text(
//                             orderDetails.username,
//                             style: semibold14Black,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ],
//                     ),
//                     heightSpace,
//                     Row(
//                       children: [
//                         const Iconify(Carbon.phone,
//                             color: greyColor, size: 18.0),
//                         width5Space,
//                         Expanded(
//                           child: Text(
//                             orderDetails.phone,
//                             style: semibold14Black,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ],
//                     )
//                   ],
//                 ),
//               )
//             ],
//           ),
//         )
//       ],
//     );
//   }
//
//   mapCreated(GoogleMapController controller) async {
//     mapController = controller;
//     await marker();
//     if (mounted) {
//       setState(() {});
//     }
//   }
//
//   marker() async {
//     allMarkers.add(
//       Marker(
//         markerId: const MarkerId("0"),
//         rotation: 0.1,
//         visible: true,
//         position: const LatLng(51.498051, -0.127758),
//         anchor: const Offset(0.4, 0.25),
//         icon: BytesMapBitmap(
//           await getBytesFromAsset("assets/restaurantDetail/map-marker.png", 50),
//           bitmapScaling: MapBitmapScaling.none,
//         ),
//       ),
//     );
//   }
//
//   orderItemsAndPriceDetail(OrderDetailsModel orderDetails) {
//     return Container(
//       clipBehavior: Clip.hardEdge,
//       width: double.maxFinite,
//       decoration: BoxDecoration(
//         color: whiteColor,
//         borderRadius: BorderRadius.circular(10.0),
//         boxShadow: boxShadow,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(fixPadding),
//             color: recColor,
//             child: const Row(
//               children: [
//                 Expanded(
//                   flex: 8,
//                   child: Text(
//                     "Order Items",
//                     style: semibold16Black,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 width5Space,
//                 Expanded(
//                   flex: 2,
//                   child: Text(
//                     "Qty",
//                     style: semibold16Black,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 width5Space,
//                 Expanded(
//                   flex: 3,
//                   child: Text(
//                     "Amount",
//                     style: semibold16Black,
//                     textAlign: TextAlign.right,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(fixPadding),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 ...orderDetails.items.map(
//                   (orderItem) {
//                     return Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         orderItemInfo(
//                           orderItem.item.name,
//                           orderItem.count.toString(),
//                           "\$${(orderItem.item.price * orderItem.count).toStringAsFixed(2)}",
//                         ),
//                         height5Space,
//                       ],
//                     );
//                   },
//                 ),
//                 // orderItemInfo("Veg Sandwich", "1", "\$6.00"),
//                 // height5Space,
//                 // orderItemInfo("Veg Frankie", "2", "\$8.00"),
//                 // height5Space,
//                 // orderItemInfo("Margherita Pizza", "1", "\$10.00"),
//                 // height5Space,
//                 orderItemInfo(
//                   "Total Amount",
//                   "",
//                   "\$${orderDetails.totalAmount.toStringAsFixed(2)}",
//                 ),
//                 height5Space,
//                 heightSpace,
//                 Text.rich(
//                   TextSpan(
//                     text: "Service Tax : ",
//                     style: semibold14Grey,
//                     children: [
//                       TextSpan(
//                         text: "\$${orderDetails.serviceTax.toStringAsFixed(2)}",
//                         style: medium14Black,
//                       ),
//                     ],
//                   ),
//                   textAlign: TextAlign.right,
//                 ),
//                 height5Space,
//                 Text.rich(
//                   TextSpan(
//                     text: "Delivery Charge : ",
//                     style: semibold14Grey,
//                     children: [
//                       TextSpan(
//                           text: "\$${orderDetails.deliveryPrice.toStringAsFixed(2)}",
//                           style: medium14Black)
//                     ],
//                   ),
//                   textAlign: TextAlign.right,
//                 ),
//                 height5Space,
//                 heightSpace,
//                 Text.rich(
//                   TextSpan(
//                     text: "Payable Amount : ",
//                     style: semibold14Black,
//                     children: [
//                       TextSpan(
//                         text: "\$${orderDetails.totalPrice.toStringAsFixed(2)}",
//                         style: bold14Primary,
//                       ),
//                     ],
//                   ),
//                   textAlign: TextAlign.right,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   orderItemInfo(String title, String qty, String amount) {
//     return Row(
//       children: [
//         Expanded(
//           flex: 8,
//           child: Text(
//             title,
//             style: medium14Black,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//         width5Space,
//         Expanded(
//           flex: 2,
//           child: Text(
//             qty,
//             style: medium14Black,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//         width5Space,
//         Expanded(
//           flex: 3,
//           child: Text(
//             amount,
//             style: medium14Black,
//             overflow: TextOverflow.ellipsis,
//             textAlign: TextAlign.right,
//           ),
//         ),
//       ],
//     );
//   }
//
//   orderInfo(OrderModel order, Size size) {
//     return Container(
//       height: 90.0,
//       clipBehavior: Clip.hardEdge,
//       width: double.maxFinite,
//       decoration: BoxDecoration(
//         color: whiteColor,
//         borderRadius: BorderRadius.circular(10.0),
//         boxShadow: boxShadow,
//       ),
//       child: Row(
//         children: [
//           imageBox(order.image),
//           Expanded(
//             child: Stack(
//               children: [
//                 orderContent(size, order),
//                 if (order.status == "Preparing")
//                   statusBox("Preparing", orangeColor),
//                 if (order.status == "Dispatch")
//                   statusBox("Dispatch", primaryColor),
//                 if (order.status == "Ordered") statusBox("Dispatch", greyColor)
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   statusBox(String text, Color color) {
//     return Align(
//       alignment: Alignment.bottomRight,
//       child: Container(
//         padding: const EdgeInsets.symmetric(
//             horizontal: fixPadding * 1.5, vertical: fixPadding / 2),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.2),
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(10.0),
//           ),
//         ),
//         child: Text(text, style: bold14Grey.copyWith(color: color)),
//       ),
//     );
//   }
//
//   imageBox(String image) {
//     return Container(
//       width: 65.0,
//       decoration: BoxDecoration(
//         image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
//       ),
//     );
//   }
//
//   Widget orderContent(Size size, OrderModel order) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: fixPadding),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: Text(
//                   order.name,
//                   style: medium16Black,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//               widthSpace,
//               Text("${order.itemsCount} Items", style: semibold14Grey)
//             ],
//           ),
//           heightBox(3.0),
//           Row(
//             children: [
//               Container(
//                 height: 12.0,
//                 width: 12.0,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(color: primaryColor, width: 2.0),
//                 ),
//               ),
//               width5Space,
//               Expanded(
//                 child: Text(
//                   order.orderId,
//                   style: semibold14Grey,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               )
//             ],
//           ),
//           heightBox(3.0),
//           ConstrainedBox(
//             constraints: BoxConstraints(maxWidth: size.width - 240),
//             child: Text(
//               "\$${order.totalPrice.toStringAsFixed(2)}",
//               style: bold16Black,
//               overflow: TextOverflow.ellipsis,
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
