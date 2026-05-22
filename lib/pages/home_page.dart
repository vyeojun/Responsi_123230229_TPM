import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF1E2D1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFDCC3AA),
        elevation: 0,
        title: const Text(
          'Home',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Colors.black87, size: 28),
            onPressed: () => _showLogoutDialog(authCtrl),
            tooltip: 'Logout',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              FutureBuilder<String>(
                future: authCtrl.getUsername(),
                builder: (context, snap) {
                  final name = snap.data ?? '';
                  return Text(
                    'Selamat datang, $name! 👋',
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                    ),
                  );
                },
              ),
              const SizedBox(height: 4),
              const Text(
                'Harry Potter App',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    _MenuCard(
                      icon: Icons.auto_fix_high,
                      emoji: '✨',
                      label: 'Spells',
                      color: const Color(0xFFDCC3AA),
                      onTap: () => Get.toNamed(AppRoutes.SPELLS),
                    ),
                    _MenuCard(
                      icon: Icons.castle,
                      emoji: '🏰',
                      label: 'Houses',
                      color: const Color(0xFFDCC3AA),
                      onTap: () => Get.toNamed(AppRoutes.HOUSES),
                    ),
                    _MenuCard(
                      icon: Icons.person,
                      emoji: '👤',
                      label: 'Profile',
                      color: const Color(0xFFDCC3AA),
                      onTap: () => Get.toNamed(AppRoutes.PROFILE),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(AuthController authCtrl) {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFFFFF8F0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Logout', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        content: const Text('Yakin ingin logout?', style: TextStyle(color: Colors.black54)),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal', style: TextStyle(color: Colors.black54)),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              authCtrl.logout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String emoji;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.emoji,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: const Color(0xFFFFF8F0),
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Text(emoji, style: const TextStyle(fontSize: 32)),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
