import 'package:get/get.dart';
import 'package:new_project/views/home_screen.dart';
import 'package:new_project/views/live_stream_page.dart';
import 'package:new_project/views/login_screen.dart';
import 'package:new_project/views/onboarding_screen.dart';
import 'package:new_project/views/payment_method_page.dart';
import 'package:new_project/views/payment_success_page.dart';

import '../views/order_activity_screen.dart';
import '../views/signup_view.dart';




abstract class AppRoutes {
  static const ONBOARDING = '/onboarding';
  static const LOGIN = '/login';
  static const SIGNUP = '/signup';
  static const HOME = '/home';
  static const ORDERS = '/orders';
  static const LIVE_STREAM = '/live-stream';
  static const PAYMENT_METHOD = '/payment-method';
  static const PAYMENT_SUCCESS = '/payment-success';
  static const REVIEW = '/review';

}
abstract class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.ONBOARDING,
      page: () => OnboardingScreen(),
    ),
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => LoginScreen(),
    ),
    GetPage(
      name: AppRoutes.SIGNUP,
      page: () => SignUpView(),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => HomePage(),
    ),
    GetPage(
      name: AppRoutes.ORDERS,
      page: () => OrderActivityScreen(),
    ),
    GetPage(
      name: AppRoutes.LIVE_STREAM,
      page: () => LiveStreamPage(),
    ),
    GetPage(
      name: AppRoutes.PAYMENT_METHOD,
      page: () => PaymentMethodPage(),
    ),
    GetPage(
      name: AppRoutes.PAYMENT_SUCCESS,
      page: () => PaymentSuccessPage(),
    ),
    // REVIEW route only appears once

  ];
}








