import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cinema_booking_app/app/data/database_helper.dart';
import 'package:cinema_booking_app/app/data/models/theater_model.dart';
import 'package:cinema_booking_app/app/services/location_service.dart';

class TheaterController extends GetxController {
  final selectedCity = 'MEDAN'.obs;
  final cities = <String>[].obs;
  final theaters = <TheaterModel>[].obs;
  final isLoading = false.obs;
  final currentPosition = Rxn<Position>();
  final expandedTheaters = <int, bool>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadCities();
    getCurrentLocation();
  }

  Future<void> loadCities() async {
    try {
      final citiesList = await DatabaseHelper.instance.getCities();
      cities.value = citiesList;
      if (citiesList.isNotEmpty) {
        await loadTheaters(selectedCity.value);
      }
    } catch (e) {
      print('Error loading cities: $e');
    }
  }

  Future<void> loadTheaters(String city) async {
    isLoading.value = true;
    try {
      final theatersList = await DatabaseHelper.instance.getTheatersByCity(
        city,
      );
      theaters.value = theatersList;
      selectedCity.value = city;
    } catch (e) {
      print('Error loading theaters: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      final position = await LocationService.getCurrentLocation();
      if (position != null) {
        currentPosition.value = position;
      }
    } catch (e) {
      print('Error getting location: $e');
    }
  }

  double? getDistanceToTheater(TheaterModel theater) {
    if (currentPosition.value == null) return null;

    return LocationService.calculateDistance(
      currentPosition.value!.latitude,
      currentPosition.value!.longitude,
      theater.latitude,
      theater.longitude,
    );
  }

  void toggleTheaterExpansion(int theaterId) {
    expandedTheaters[theaterId] = !(expandedTheaters[theaterId] ?? false);
  }

  bool isTheaterExpanded(int theaterId) {
    return expandedTheaters[theaterId] ?? false;
  }
}
