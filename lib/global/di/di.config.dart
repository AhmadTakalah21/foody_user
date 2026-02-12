// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:pn_fl_foody_user/features/app_manager/cubit/app_manager_cubit.dart'
    as _i3;
import 'package:pn_fl_foody_user/features/auth/cubit/auth_cubit.dart' as _i24;
import 'package:pn_fl_foody_user/features/auth/service/auth_service.dart'
    as _i5;
import 'package:pn_fl_foody_user/features/cart/cubit/cart_cubit.dart' as _i25;
import 'package:pn_fl_foody_user/features/cart/service/cart_service.dart'
    as _i6;
import 'package:pn_fl_foody_user/features/favourite/cubit/favorite_cubit.dart'
    as _i8;
import 'package:pn_fl_foody_user/features/foodDetail/cubit/food_detail_cubit.dart'
    as _i9;
import 'package:pn_fl_foody_user/features/home/cubit/home_cubit.dart' as _i26;
import 'package:pn_fl_foody_user/features/home/service/home_service.dart'
    as _i10;
import 'package:pn_fl_foody_user/features/nearestRestaurant/cubit/nearest_restaurants_cubit.dart'
    as _i27;
import 'package:pn_fl_foody_user/features/nearestRestaurant/service/nearest_restaurants_service.dart'
    as _i11;
import 'package:pn_fl_foody_user/features/notification/cubit/notifications_cubit.dart'
    as _i28;
import 'package:pn_fl_foody_user/features/notification/service/notifications_service.dart'
    as _i13;
import 'package:pn_fl_foody_user/features/orders/cubit/orders_cubit.dart'
    as _i15;
import 'package:pn_fl_foody_user/features/orders/service/order_service.dart'
    as _i14;
import 'package:pn_fl_foody_user/features/paymentMethod/cubit/payment_methods_cubit.dart'
    as _i16;
import 'package:pn_fl_foody_user/features/product/cubit/states/product_cubit.dart'
    as _i29;
import 'package:pn_fl_foody_user/features/product/service/product_service.dart'
    as _i17;
import 'package:pn_fl_foody_user/features/profile/cubit/profile_cubit.dart'
    as _i30;
import 'package:pn_fl_foody_user/features/profile/service/profile_service.dart'
    as _i18;
import 'package:pn_fl_foody_user/features/rating/cubit/states/rating_cubit.dart'
    as _i31;
import 'package:pn_fl_foody_user/features/rating/service/rating_service.dart'
    as _i19;
import 'package:pn_fl_foody_user/features/restaurantDetail/cubit/restaurant_details_cubit.dart'
    as _i32;
import 'package:pn_fl_foody_user/features/restaurantDetail/model/restaurant_details_model.dart'
    as _i34;
import 'package:pn_fl_foody_user/features/restaurantDetail/service/restaurant_details_service.dart'
    as _i20;
import 'package:pn_fl_foody_user/features/restaurantFood/cubit/restaurant_food_cubit.dart'
    as _i21;
import 'package:pn_fl_foody_user/features/reviews/cubit/reviews_cubit.dart'
    as _i33;
import 'package:pn_fl_foody_user/features/reviews/service/reviews_service.dart'
    as _i22;
import 'package:pn_fl_foody_user/global/app_repo/app_repo.dart' as _i4;
import 'package:pn_fl_foody_user/global/di/app_module.dart' as _i35;
import 'package:pn_fl_foody_user/global/dio/dio_client.dart' as _i7;
import 'package:pn_fl_foody_user/global/services/notification_service/notification_config.dart'
    as _i12;
import 'package:shared_preferences/shared_preferences.dart' as _i23;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i1.GetIt> init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    gh.singleton<_i3.AppManagerCubit>(() => _i3.AppManagerCubit());
    gh.singleton<_i4.AppRepo>(() => _i4.AppRepo());
    gh.factory<_i5.AuthService>(() => _i5.AuthServiceImp());
    gh.factory<_i6.CartService>(() => _i6.CartServiceImp());
    gh.singleton<_i7.DioClient>(() => _i7.DioClient());
    gh.factory<_i8.FavoriteCubit>(() => _i8.FavoriteCubit());
    gh.factory<_i9.FoodDetailCubit>(() => _i9.FoodDetailCubit());
    gh.factory<_i10.HomeService>(() => _i10.HomeServiceImp());
    gh.factory<_i11.NearestRestaurantsService>(
        () => _i11.NearestRestaurantsServiceImp());
    gh.singleton<_i12.NotaficationsService>(() => _i12.NotaficationsService());
    gh.factory<_i13.NotificationsService>(() => _i13.NotificationsServiceImp());
    gh.factory<_i14.OrderService>(() => _i14.OrderServiceImp());
    gh.factory<_i15.OrdersCubit>(
        () => _i15.OrdersCubit(gh<_i14.OrderService>()));
    gh.factory<_i16.PaymentMethodsCubit>(() => _i16.PaymentMethodsCubit());
    gh.factory<_i17.ProductService>(() => _i17.ProductServiceImp());
    gh.factory<_i18.ProfileService>(() => _i18.ProfileServiceImp());
    gh.factory<_i19.RatingService>(() => _i19.RatingServiceImp());
    gh.factory<_i20.RestaurantDetailsService>(
        () => _i20.RestaurantDetailsServiceImp(gh<_i7.DioClient>()));
    gh.factory<_i21.RestaurantFoodCubit>(() => _i21.RestaurantFoodCubit(
          gh<_i10.HomeService>(),
          gh<_i17.ProductService>(),
        ));
    gh.factory<_i22.ReviewsService>(() => _i22.ReviewsServiceImp());
    await gh.factoryAsync<_i23.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.factory<_i24.AuthCubit>(() => _i24.AuthCubit(gh<_i5.AuthService>()));
    gh.factory<_i25.CartCubit>(() => _i25.CartCubit(gh<_i6.CartService>()));
    gh.factory<_i26.HomeCubit>(() => _i26.HomeCubit(gh<_i10.HomeService>()));
    gh.factory<_i27.NearestRestaurantsCubit>(() =>
        _i27.NearestRestaurantsCubit(gh<_i11.NearestRestaurantsService>()));
    gh.factory<_i28.NotificationsCubit>(
        () => _i28.NotificationsCubit(gh<_i13.NotificationsService>()));
    gh.factory<_i29.ProductCubit>(
        () => _i29.ProductCubit(gh<_i17.ProductService>()));
    gh.factory<_i30.ProfileCubit>(
        () => _i30.ProfileCubit(gh<_i18.ProfileService>()));
    gh.factory<_i31.RatingCubit>(
        () => _i31.RatingCubit(gh<_i19.RatingService>()));
    gh.factory<_i32.RestaurantDetailsCubit>(
        () => _i32.RestaurantDetailsCubit(gh<_i20.RestaurantDetailsService>()));
    gh.factory<_i33.ReviewsCubit>(() => _i33.ReviewsCubit(
          gh<_i22.ReviewsService>(),
          gh<List<_i34.ReviewModel>>(),
        ));
    return this;
  }
}

class _$AppModule extends _i35.AppModule {}
