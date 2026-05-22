import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spells_controller.dart';
import '../models/spell_model.dart';
import '../routes/app_routes.dart';

class SpellsPage extends StatelessWidget {
  const SpellsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<SpellsController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF1E2D1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFDCC3AA),
        elevation: 0,
        title: const Text(
          'Spells',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            tooltip: 'Favorite Spells',
            onPressed: () => Get.toNamed(AppRoutes.FAVORITE_SPELLS),
          ),
          const SizedBox(width: 8),
        ],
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
                  onPressed: ctrl.fetchSpells,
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
          itemCount: ctrl.spells.length,
          itemBuilder: (context, index) {
            final spell = ctrl.spells[index];
            return _SpellCard(spell: spell, ctrl: ctrl);
          },
        );
      }),
    );
  }
}

class _SpellCard extends StatelessWidget {
  final SpellModel spell;
  final SpellsController ctrl;

  const _SpellCard({required this.spell, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF8F0),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        title: Text(
          spell.spell,
          style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black87),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            spell.use,
            style: const TextStyle(color: Colors.black54, fontSize: 14),
          ),
        ),
        trailing: Obx(() {
          final fav = ctrl.isFavorite(spell);
          return IconButton(
            icon: Icon(
              fav ? Icons.favorite : Icons.favorite_border,
              color: fav ? Colors.red : Colors.grey,
            ),
            onPressed: () {
              if (fav) {
                Get.defaultDialog(
                  title: 'Hapus Favorite',
                  middleText: 'Yakin ingin menghapus spell ini?',
                  backgroundColor: const Color(0xFFFFF8F0),
                  titleStyle: const TextStyle(
                      color: Colors.black87, fontWeight: FontWeight.bold),
                  middleTextStyle: const TextStyle(color: Colors.black54),
                  textConfirm: 'Iya',
                  textCancel: 'Tidak',
                  confirmTextColor: Colors.white,
                  buttonColor: Colors.red,
                  cancelTextColor: Colors.black87,
                  radius: 20,
                  onConfirm: () {
                    Get.back();
                    ctrl.removeFavorite(spell);
                  },
                );
              } else {
                ctrl.toggleFavorite(spell);
              }
            },
          );
        }),
      ),
    );
  }
}
