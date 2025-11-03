import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cinema_booking_app/app/modules/theater/controllers/theater_controller.dart';
import 'package:cinema_booking_app/app/routes/app_routes.dart';

class TheaterView extends GetView<TheaterController> {
  const TheaterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF3B4674),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // PERBAIKAN: Logout dan kembali ke login
            Get.offAllNamed(Routes.LOGIN);
          },
        ),
        title: const Text(
          'THEATER',
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false, // Nonaktifkan default back button
      ),
      body: Column(
        children: [
          _buildCitySelector(),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              return _buildTheaterList();
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildCitySelector() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Color(0xFF3B4674)),
          const SizedBox(width: 8),
          Expanded(
            child: Obx(
              () => DropdownButton<String>(
                value: controller.selectedCity.value,
                isExpanded: true,
                underline: Container(),
                icon: const Icon(Icons.keyboard_arrow_down),
                items: controller.cities.map((String city) {
                  return DropdownMenuItem<String>(
                    value: city,
                    child: Text(
                      city,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    controller.loadTheaters(newValue);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTheaterList() {
    return Obx(() {
      if (controller.theaters.isEmpty) {
        return const Center(child: Text('No theaters found in this city'));
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.theaters.length,
        itemBuilder: (context, index) {
          final theater = controller.theaters[index];
          final distance = controller.getDistanceToTheater(theater);

          return Obx(() {
            final isExpanded = controller.isTheaterExpanded(theater.id!);

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                onTap: () => controller.toggleTheaterExpansion(theater.id!),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              theater.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3B4674),
                              ),
                            ),
                          ),
                          Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: Colors.grey[600],
                          ),
                        ],
                      ),
                      if (distance != null) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 16,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${distance.toStringAsFixed(2)} km from your location',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (isExpanded) ...[
                        const Divider(height: 24),
                        _buildTheaterDetails(theater),
                      ],
                    ],
                  ),
                ),
              ),
            );
          });
        },
      );
    });
  }

  Widget _buildTheaterDetails(theater) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(Icons.location_city, 'City', theater.city),
        const SizedBox(height: 8),
        _buildDetailRow(
          Icons.gps_fixed,
          'Coordinates',
          '${theater.latitude.toStringAsFixed(4)}, ${theater.longitude.toStringAsFixed(4)}',
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Get.snackbar(
                'Theater Selected',
                'You selected ${theater.name}',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3B4674),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'View Movies',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
