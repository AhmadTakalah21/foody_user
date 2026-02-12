// part of 'food_details_serivce.dart';
//
// @Injectable(as: FoodDetailsService)
// class FoodDetailsServiceImp implements FoodDetailsService {
//   final dio = DioClient();
//
//   // TODO imlememnt api url
//
//   @override
//   Future<ItemDetailsModel> getItemDetails(int itemId) async {
//     try {
//       final response = await dio.get("item_details?id=$itemId");
//       final itemJson = response.data["data"] as Map<String, dynamic>;
//
//       return ItemDetailsModel.fromJson(itemJson);
//     } catch (e) {
//       rethrow;
//     }
//   }
// }
