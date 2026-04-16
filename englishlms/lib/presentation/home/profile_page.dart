import 'package:englishlms/core/services/local_storage_service.dart';
import 'package:englishlms/presentation/home/Subscription_page.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';

class ProfilePage extends StatefulWidget {
  final VoidCallback? onLevelChanged;
  const ProfilePage({super.key, this.onLevelChanged});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _getPlanName(int? planId) {
    switch (planId) {
      case 1:
        return "Free Plan";
      case 2:
        return "90 Days Pro";
      case 3:
        return "180 Days Mastery";
      default:
        return "Free Plan";
    }
  }

  Future<Map<String, dynamic>> _fetchPageData() async {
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

    final completedDays = await LocalStorageService.getCompletedDays(levelId);
    final completedLessons = await LocalStorageService.getCompletedLessons(levelId);
    
    int xp = completedLessons.length * 15;

    return {
      "userProfile": userJson,
      "level": currentLevelStr,
      "daysActive": completedDays.length,
      "xp": xp
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      body: FutureBuilder<Map<String, dynamic>>(
        future: _fetchPageData(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final data = snapshot.data!;
          final userProfile = data['userProfile'] as Map<String, dynamic>?;
          final String currentLevel = data['level'] as String;
          final int daysActive = data['daysActive'] as int;
          final int xp = data['xp'] as int;

          final String name = userProfile?['name'] ?? "Guest User";
          final String email = userProfile?['email'] ?? "No email linked";
          final int? planId = userProfile?['subscription_plan_id'];
          final String expiresAt =
              userProfile?['subscription_expires_at'] ?? "No expiry";

          return Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(child: _buildHeader(name, email)),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: _buildStatsGrid(currentLevel, xp, daysActive),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _sectionLabel("Current Plan"),
                        _buildSubscriptionCard(
                          context,
                          _getPlanName(planId),
                          planId == 1
                              ? "Upgrade for full access"
                              : "Expires on: $expiresAt",
                          planId == 1,
                        ),
                        const SizedBox(height: 20),
                        _sectionLabel("Account Settings"),
                        _buildSettingsTile(
                          Icons.person_outline_rounded,
                          "Personal Info",
                          AppColors.accentCyan,
                        ),
                        _buildSettingsTile(
                          Icons.security_rounded,
                          "Security",
                          AppColors.accentViolet,
                        ),
                        _buildSettingsTile(
                          Icons.notifications_none_rounded,
                          "Notifications",
                          AppColors.accentAmber,
                        ),
                        const SizedBox(height: 20),
                        _sectionLabel("App Preferences"),
                        _buildSettingsTile(
                          Icons.dark_mode_outlined,
                          "Dark Mode",
                          AppColors.accentMint,
                          trailing: "Always On",
                        ),
                        _buildSettingsTile(
                          Icons.language_rounded,
                          "Language",
                          AppColors.accentCyan,
                          trailing: "English",
                        ),
                        _buildSettingsTile(
                          Icons.trending_up_rounded,
                          "Current Level",
                          AppColors.accentViolet,
                          trailing: currentLevel,
                          onTap: () => _showLevelSelectionBottomSheet(
                            context,
                            currentLevel,
                          ),
                        ),
                        const SizedBox(height: 40),
                        _buildLogoutButton(context),
                        const SizedBox(height: 100),
                      ]),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: null,
    );
  }

  Widget _buildSubscriptionCard(
    BuildContext context,
    String plan,
    String status,
    bool isFree,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accentViolet.withOpacity(0.8),
            AppColors.accentViolet.withOpacity(0.4),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentViolet.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "MY PLAN",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  plan,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SubscriptionPage(),
                ),
              );
              if (result == true && mounted) {
                setState(() {});
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.accentViolet,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            child: Text(
              isFree ? "Upgrade" : "Manage",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String name, String email) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
        border: Border.all(color: AppColors.borderSubtle.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Center(
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColors.accentViolet.withOpacity(0.2),
                  child: Text(
                    name[0],
                    style: const TextStyle(
                      fontSize: 32,
                      color: AppColors.accentViolet,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.accentMint,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.edit_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            email,
            style: const TextStyle(color: AppColors.textSecond, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // ================= STATISTICS GRID =================

  Widget _buildStatsGrid(String currentLevel, int xp, int daysActive) {
    return Row(
      children: [
        Expanded(
          child: _statCard("Total Points", xp.toString(), AppColors.accentAmber),
        ),
        const SizedBox(width: 12),
        Expanded(child: _statCard("Days Active", daysActive.toString(), AppColors.accentCyan)),
        const SizedBox(width: 12),
        Expanded(child: _statCard("Level", currentLevel, AppColors.accentMint)),
      ],
    );
  }

  Widget _statCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.bgSurface.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textDim,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  // ================= SETTINGS UI COMPONENTS =================

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12, top: 10),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: AppColors.textDim,
          fontSize: 11,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    IconData icon,
    String title,
    Color color, {
    String? trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.bgSurface.withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: color, size: 22),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: trailing != null
            ? Text(
                trailing,
                style: const TextStyle(color: AppColors.textDim, fontSize: 13),
              )
            : const Icon(Icons.chevron_right_rounded, color: AppColors.textDim),
        onTap: onTap ?? () {},
      ),
    );
  }

  void _showLevelSelectionBottomSheet(
    BuildContext context,
    String currentLevel,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _LevelSelectionSheet(
        currentLevel: currentLevel,
        onLevelSelected: (newLevel) async {
          await LocalStorageService.saveLevel(newLevel);
          if (context.mounted) {
            Navigator.pop(context);
            setState(() {});
            // Notify parent about the change
            widget.onLevelChanged?.call();
          }
        },
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return InkWell(
      onTap: () async {
        await LocalStorageService.clearAll();
        // Add navigation to Login screen here
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.accentRose.withOpacity(0.3)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout_rounded, color: AppColors.accentRose, size: 20),
            SizedBox(width: 8),
            Text(
              "Logout Session",
              style: TextStyle(
                color: AppColors.accentRose,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LevelSelectionSheet extends StatelessWidget {
  final String currentLevel;
  final Function(String) onLevelSelected;

  const _LevelSelectionSheet({
    required this.currentLevel,
    required this.onLevelSelected,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> levels = [
      {
        "title": "Junior",
        "subtitle": "Perfect for beginners",
        "emoji": "🧒",
        "color": const Color(0xFF10B981),
      },
      {
        "title": "School",
        "subtitle": "Build your foundation",
        "emoji": "🏫",
        "color": const Color(0xFF7C3AED),
      },
      {
        "title": "College",
        "subtitle": "Advanced & in-depth",
        "emoji": "🎓",
        "color": const Color(0xFFF59E0B),
      },
      {
        "title": "College Foundation",
        "subtitle": "Combine foundation topics with college level English",
        "emoji": " 📚",
        "color": const Color(0xFFF59E0B),
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: const BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Change Your Level",
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Select the level that best matches your knowledge.",
            style: TextStyle(color: AppColors.textSecond, fontSize: 14),
          ),
          const SizedBox(height: 24),
          ...levels.map((level) {
            final bool isSelected = currentLevel == level['title'];
            return GestureDetector(
              onTap: () => onLevelSelected(level['title']),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isSelected
                      ? (level['color'] as Color).withOpacity(0.12)
                      : AppColors.bgDeep.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? level['color'] : AppColors.borderSubtle,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: (level['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          level['emoji'],
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            level['title'],
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            level['subtitle'],
                            style: const TextStyle(
                              color: AppColors.textSecond,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isSelected)
                      Icon(
                        Icons.check_circle_rounded,
                        color: level['color'],
                        size: 24,
                      ),
                  ],
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
