import 'package:flutter/material.dart';
import 'app_colors.dart';

class RankingPage extends StatelessWidget {
  const RankingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Professional App Bar
          SliverAppBar(
            backgroundColor: AppColors.bgDeep,
            elevation: 0,
            toolbarHeight: 64,
            leading: const Padding(
              padding: EdgeInsets.all(12.0),
              child: Icon(Icons.menu_rounded, color: AppColors.textSecond),
            ),
            title: Column(
              children: const [
                Text(
                  "LEADERBOARD",
                  style: TextStyle(
                    color: AppColors.textSecond,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Top Performers This Week",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            centerTitle: true,
            // actions: [
            //   IconButton(
            //     onPressed: () => _handleLogout(context),
            //     icon: const Icon(Icons.logout_rounded, color: AppColors.accentRose, size: 22),
            //   ),
            //   const SizedBox(width: 8),
            // ],
          ),

          // Podium Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: _buildProfessionalPodium(),
            ),
          ),

          // List Section
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 40),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                return _buildModernRankTile(
                  rank: index + 4,
                  name: "Student ${index + 4}",
                  points: 1200 - (index * 40),
                );
              }, childCount: 15),
            ),
          ),
        ],
      ),
      bottomNavigationBar: null,
    );
  }

  // ================= PROFESSONAL PODIUM =================

  Widget _buildProfessionalPodium() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Rank 2
          Expanded(
            child: _podiumItem("Ayaan", 1450, 2, AppColors.accentCyan, 120),
          ),
          const SizedBox(width: 12),
          // Rank 1
          Expanded(
            child: _podiumItem("Zoya", 1680, 1, AppColors.accentAmber, 160),
          ),
          const SizedBox(width: 12),
          // Rank 3
          Expanded(
            child: _podiumItem("Rehan", 1300, 3, AppColors.accentMint, 100),
          ),
        ],
      ),
    );
  }

  Widget _podiumItem(
    String name,
    int pts,
    int rank,
    Color color,
    double height,
  ) {
    bool isFirst = rank == 1;
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // User Avatar with "Halo"
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: color.withOpacity(isFirst ? 1 : 0.5),
                  width: 2,
                ),
              ),
              child: CircleAvatar(
                radius: isFirst ? 32 : 26,
                backgroundColor: AppColors.bgSurface,
                child: Text(
                  name[0],
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            // Rank Badge
            Transform.translate(
              offset: const Offset(0, 10),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "#$rank",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        // Podium Glass Block
        Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.bgSurface.withOpacity(0.8), AppColors.bgDeep],
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            border: Border.all(color: AppColors.borderSubtle.withOpacity(0.5)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                "$pts",
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
              const Text(
                "PTS",
                style: TextStyle(
                  color: AppColors.textDim,
                  fontSize: 8,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ================= MODERN RANK TILE =================

  Widget _buildModernRankTile({
    required int rank,
    required String name,
    required int points,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bgSurface.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSubtle.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 35,
            child: Text(
              rank.toString().padLeft(2, '0'),
              style: const TextStyle(
                color: AppColors.textDim,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.bgElevated,
            child: Text(
              name[0],
              style: const TextStyle(color: AppColors.textSecond, fontSize: 12),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.bgDeep,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Text(
              "$points",
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
