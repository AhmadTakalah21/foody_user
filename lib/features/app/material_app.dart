import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import 'package:pn_fl_foody_user/features/screens.dart';

import '../../global/navigation/global_nav_key.dart';
import '../product/product_view.dart';
import '../product/model/product_model.dart';


class MaterialAppView extends StatefulWidget {
  const MaterialAppView({super.key, required this.initialRoute});

  final String initialRoute;

  @override
  State<MaterialAppView> createState() => _MaterialAppViewState();
}

class _MaterialAppViewState extends State<MaterialAppView> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(
        statusBarColor: primaryColor,
        statusBarIconBrightness: Brightness.light,
      ),
      child: MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        title: 'Foody user',
        theme: theme,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        onGenerateRoute: (settings) => routes(settings, widget.initialRoute),
      ),
    );
  }

  Route<dynamic>? routes(settings, String initialRoute) {
    switch (settings.name) {
      case '/':
        return PageTransition(
          child: SplashView(initialRoute: initialRoute),
          type: PageTransitionType.fade,
          settings: settings,
        );
      case '/onboarding':
        return PageTransition(
          child: const OnboardingView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/signin':
        return PageTransition(
          child: const SignInView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/signup':
        return PageTransition(
          child: const SignUpView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/verification':
        return PageTransition(
          child: const VerificationView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/bottomBar':
        return PageTransition(
          child: const BottomBar(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/home':
        return PageTransition(
          child: const HomeView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/notification':
        return PageTransition(
          child: const NotificationView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/search':
        return PageTransition(
          child: const SearchView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/foodDetail':
        final product = settings.arguments as ProductModel;
        return PageTransition(
          child: FoodDetailView(product: product),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );

      case '/restaurantDetail':
        return PageTransition(
          child: const RestaurantDetailView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/categoryWiseFood':
        return PageTransition(
          child: const ProductView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      // case '/reviews':
      //   return PageTransition(
      //     child: const ReviewsView(),
      //     type: PageTransitionType.rightToLeft,
      //     settings: settings,
      //   );
      case '/cart':
        return PageTransition(
          child: const CartView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/nearestRestaurant':
        return PageTransition(
          child: const NearestRestaurantView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/restuarantFood':
        final args = settings.arguments;
        if (args is Map<String, dynamic> &&
            args.containsKey('restaurantId') &&
            args.containsKey('restaurantName')) {
          return PageTransition(
            child: RestaurantFoodView(
              restaurantId: args['restaurantId'],
              restaurantName: args['restaurantName'],
            ),
            type: PageTransitionType.rightToLeft,
            settings: settings,
          );
        } else {
          debugPrint('❌ Missing or invalid arguments for /restuarantFood: $args');
          return null;
        }




      case '/orders':
        return PageTransition(
          child: const OrdersView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/orderDetail':
      //   return PageTransition(
      //     child: const OrderDetailView(),
      //     type: PageTransitionType.rightToLeft,
      //     settings: settings,
      //   );
      case '/trackOrder':
        return PageTransition(
          child: const TrackOrderView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/chat':
        return PageTransition(
          child: const ChatView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/rating':
        return PageTransition(
          child: const RatingView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/favourite':
        // return PageTransition(
        //   child: const FavouriteView(),
        //   type: PageTransitionType.rightToLeft,
        //   settings: settings,
        // );
      case '/selectDeliveryAddress':
        return PageTransition(
          child: const SelectDeliveryAddressView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/addNewAddress':
        return PageTransition(
          child: const AddNewAddressScreen(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/paymentMethod':
        return PageTransition(
          child: const PaymentMethodView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/creditcard':
        return PageTransition(
          child: const CreditCardView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/success':
        return PageTransition(
          child: const SuccessView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/profile':
        return PageTransition(
          child: const ProfileView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/editProfile':
        return PageTransition(
          child: const EditProfileView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/address':
        return PageTransition(
          child: const AddressView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/settings':
        return PageTransition(
          child: const SettingsView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/termsAndCondition':
        return PageTransition(
          child: const TermsAndConditionView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/privacyPolicy':
        return PageTransition(
          child: const PrivacyPolicyView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      case '/helpAndSupport':
        return PageTransition(
          child: const HelpAndSupportView(),
          type: PageTransitionType.rightToLeft,
          settings: settings,
        );
      default:
        return null;
    }
  }
}
