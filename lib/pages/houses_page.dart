import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/houses_controller.dart';

class HousesPage extends StatelessWidget {
  const HousesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HousesController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF1E2D1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFDCC3AA),
        elevation: 0,
        title: const Text(
          'Houses',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Obx(() {
        if (ctrl.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFDCC3AA)),
          );
        }
        if (ctrl.errorMessage.value != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(ctrl.errorMessage.value!,
                    style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: ctrl.fetchHouses,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDCC3AA),
                    foregroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: ctrl.houses.length,
          itemBuilder: (context, index) {
            final house = ctrl.houses[index];
            return Obx(() {
              final isSelected = ctrl.selectedHouse.value == house.house;
              return Card(
                color: const Color(0xFFFFF8F0),
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                elevation: isSelected ? 5 : 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: isSelected
                      ? const BorderSide(color: Color(0xFFDCC3AA), width: 2)
                      : BorderSide.none,
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: Text(
                    house.emoji,
                    style: const TextStyle(fontSize: 36),
                  ),
                  title: Text(
                    house.house,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: isSelected
                          ? const Color(0xFF8B5E3C)
                          : Colors.black87,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      'Founder: ${house.founder}',
                      style: const TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                  ),
                  trailing: Checkbox(
                    value: isSelected,
                    onChanged: (_) => ctrl.selectHouse(house.house),
                    checkColor: Colors.white,
                    activeColor: const Color(0xFFDCC3AA),
                    side: const BorderSide(color: Colors.black38),
                  ),
                  onTap: () => ctrl.selectHouse(house.house),
                ),
              );
            });
          },
        );
      }),
    );
  }
}
