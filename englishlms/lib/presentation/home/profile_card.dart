import 'package:flutter/material.dart';
import '../../core/services/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.bgDeep,
    required this.bgSurface,
    required this.borderSubtle,
    required this.accentViolet,
    required this.accentCyan,
    required this.accentMint,
    required this.accentAmber,
    required this.textPrimary,
    required this.textSecond,
    required this.textDim,
  });

  final Color bgDeep;
  final Color bgSurface;
  final Color borderSubtle;
  final Color accentViolet;
  final Color accentCyan;
  final Color accentMint;
  final Color accentAmber;
  final Color textPrimary;
  final Color textSecond;
  final Color textDim;

  Future<Map<String, dynamic>> _loadUserData() async {
    final userJson = await LocalStorageService.getUserModel();
    final currentLevelStr = await LocalStorageService.getLevel() ?? "Junior";

    int levelId = 1;
    switch (currentLevelStr) {
      case 'Junior': levelId = 1; break;
      case 'School': levelId = 2; break;
      case 'College': levelId = 3; break;
      case 'College Foundation': levelId = 4; break;
      default:
        levelId = int.tryParse(currentLevelStr.replaceAll(RegExp(r'[^0-9]'), '')) ?? 1;
    }

    String name = "User";
    int planId = 1;
    if (userJson != null) {
      name = userJson['name']?.toString() ?? "User";
      planId = userJson['subscription_plan_id'] as int? ?? 1;
    } else {
      final prefs = await SharedPreferences.getInstance();
      name = prefs.getString("user_name") ?? "User";
    }

    final completedDays = await LocalStorageService.getCompletedDays(levelId);
    final completedLessons = await LocalStorageService.getCompletedLessons(levelId);
    
    int totalDays = planId == 3 ? 180 : (planId == 2 ? 90 : 7);
    int doneDays = completedDays.length;
    int xp = completedLessons.length * 15;

    return {
      "name": name,
      "level": currentLevelStr,
      "totalDays": totalDays,
      "doneDays": doneDays,
      "xp": xp
    };
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _loadUserData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 180,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final userData = snapshot.data as Map<String, dynamic>?;
        final userName = userData?['name'] ?? "User";
        final userLevel = userData?['level'] ?? "Not Enrolled";
        final int doneDays = userData?['doneDays'] as int? ?? 0;
        final int totalDays = userData?['totalDays'] as int? ?? 90;
        final int xp = userData?['xp'] as int? ?? 0;
        final int leftDays = (totalDays - doneDays).clamp(0, totalDays);
        final double percent = totalDays > 0 ? doneDays / totalDays : 0.0;
        final String xpString = xp > 1000 ? '${(xp/1000).toStringAsFixed(1)}k XP' : '$xp XP';

        return Container(
          margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1A1F35), Color(0xFF111827)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: borderSubtle),
            boxShadow: [
              BoxShadow(
                color: accentViolet.withValues(alpha: 0.12),
                blurRadius: 30,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [accentViolet, accentCyan],
                      ),
                    ),
                    child: const CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(
                        'https://i.pravatar.cc/150?u=a',
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: TextStyle(
                            color: textPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          userLevel,
                          style: TextStyle(color: textSecond, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      const Text("🔥", style: TextStyle(fontSize: 20)),
                      const SizedBox(height: 2),
                      Text(
                        "$doneDays day",
                        style: TextStyle(
                          color: accentAmber,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // XP bar
              Row(
                children: [
                  Text(
                    "XP",
                    style: TextStyle(
                      color: textDim,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          height: 8,
                          decoration: BoxDecoration(
                            color: bgDeep,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: percent.clamp(0.0, 1.0),
                          child: Container(
                            height: 8,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [accentViolet, accentCyan],
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "${(percent * 100).toInt()}%",
                    style: TextStyle(
                      color: textSecond,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              Row(
                children: [
                  _StatChip(
                    icon: Icons.bolt_rounded,
                    label: xpString,
                    color: accentViolet,
                  ),
                  const SizedBox(width: 10),
                  _StatChip(
                    icon: Icons.check_circle_outline_rounded,
                    label: "$doneDays Done",
                    color: accentMint,
                  ),
                  const SizedBox(width: 10),
                  _StatChip(
                    icon: Icons.timer_outlined,
                    label: "$leftDays Left",
                    color: accentCyan,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 14),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
