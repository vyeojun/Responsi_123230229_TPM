import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spells_controller.dart';
import '../models/spell_model.dart';

class FavoriteSpellsPage extends StatelessWidget {
  const FavoriteSpellsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<SpellsController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF1E2D1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFDCC3AA),
        elevation: 0,
        title: const Text(
          'Favorite Spells',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Obx(() {
        if (ctrl.favoriteSpells.isEmpty) {
          return const Center(
            child: Text(
              'Belum ada favorite spell',
              style: TextStyle(fontSize: 18, color: Colors.black54),
            ),
          );
        }
        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: ctrl.favoriteSpells.length,
          itemBuilder: (context, index) {
            final spell = ctrl.favoriteSpells[index];
            return _FavoriteCard(spell: spell, ctrl: ctrl);
          },
        );
      }),
    );
  }
}

class _FavoriteCard extends StatelessWidget {
  final SpellModel spell;
  final SpellsController ctrl;

  const _FavoriteCard({required this.spell, required this.ctrl});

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
              fontWeight: FontWeight.bold, fontSize: 17, color: Colors.black87),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            spell.use,
            style: const TextStyle(color: Colors.black54, fontSize: 14),
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_rounded, color: Colors.red, size: 28),
          onPressed: () {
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
          },
        ),
      ),
    );
  }
}
