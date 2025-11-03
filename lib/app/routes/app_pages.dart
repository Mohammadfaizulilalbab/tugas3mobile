import 'package:get/get.dart';
import 'package:cinema_booking_app/app/modules/login/bindings/login_binding.dart';
import 'package:cinema_booking_app/app/modules/login/views/login_view.dart';
import 'package:cinema_booking_app/app/modules/signup/bindings/signup_binding.dart';
import 'package:cinema_booking_app/app/modules/signup/views/signup_view.dart';
import 'package:cinema_booking_app/app/modules/theater/bindings/theater_binding.dart';
import 'package:cinema_booking_app/app/modules/theater/views/theater_view.dart';
import 'package:cinema_booking_app/app/routes/app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: Routes.THEATER,
      page: () => const TheaterView(),
      binding: TheaterBinding(),
    ),
  ];
}
