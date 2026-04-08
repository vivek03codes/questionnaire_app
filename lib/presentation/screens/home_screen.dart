import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_routes.dart';
import '../controllers/home_controller.dart';
import '../controllers/profile_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
    final profileController = Get.find<ProfileController>();

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Obx(
              () {
                final totalFilled = profileController.submissions.length;
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
                  itemCount: homeController.questionnaires.length + 2,
                  itemBuilder: (_, index) {
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Reflective\nAssessments',
                                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, height: 1.05),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    profileController.refreshData();
                                    Get.toNamed(AppRoutes.profile);
                                  },
                                  icon: const Icon(Icons.person_2_outlined),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'A simplified library of journals to help navigate your creative landscape.',
                              style: TextStyle(color: Color(0xFF5E5E68)),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF4656B8), Color(0xFF8696FD)],
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Weekly Curations', style: TextStyle(color: Colors.white70)),
                                  const SizedBox(height: 6),
                                  Text(
                                    '$totalFilled submissions completed',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    if (index == 1) {
                      return const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: Text('Questionnaire Library', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22)),
                      );
                    }

                    final item = homeController.questionnaires[index - 2];
                    final count = profileController.submissions
                        .where((element) => element.questionnaireId == item.id)
                        .length;

                    final bgColors = [
                      const Color(0xFFE5E8FF),
                      const Color(0xFFF1CEFC),
                      const Color(0xFF8DF5E4),
                    ];
                    final icon = [
                      Icons.verified_outlined,
                      Icons.psychology_outlined,
                      Icons.auto_awesome_outlined,
                    ][(index - 2) % 3];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(24),
                          onTap: () => Get.toNamed(AppRoutes.questionnaire, arguments: item),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F2FB),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 72,
                                  height: 72,
                                  decoration: BoxDecoration(
                                    color: bgColors[(index - 2) % 3],
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Icon(icon, color: const Color(0xFF4656B8), size: 32),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
                                      const SizedBox(height: 4),
                                      Text(item.description, style: const TextStyle(color: Color(0xFF5E5E68))),
                                      const SizedBox(height: 6),
                                      Text('Submissions: $count', style: const TextStyle(fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.chevron_right_rounded),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          /*
          Positioned(
            left: 16,
            right: 16,
            bottom: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(28),
                boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 24, offset: Offset(0, -4))],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _BottomTab(icon: Icons.explore_outlined, label: 'Explore', active: true),
                  _BottomTab(icon: Icons.auto_stories_outlined, label: 'Journal'),
                  _BottomTab(icon: Icons.analytics_outlined, label: 'Insights'),
                  _BottomTab(icon: Icons.person_outline, label: 'Account'),
                ],
              ),
            ),
          ),
           */
        ],
      ),
    );
  }
}

class _BottomTab extends StatelessWidget {
  const _BottomTab({
    required this.icon,
    required this.label,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final activeBg = const Color(0xFF8DF5E4).withValues(alpha: 0.35);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: active ? 12 : 8, vertical: 6),
      decoration: BoxDecoration(
        color: active ? activeBg : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF4656B8)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
