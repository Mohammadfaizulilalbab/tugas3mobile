import 'package:get/get.dart';
import 'package:cinema_booking_app/app/modules/theater/controllers/theater_controller.dart';

class TheaterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TheaterController>(() => TheaterController());
  }
}
