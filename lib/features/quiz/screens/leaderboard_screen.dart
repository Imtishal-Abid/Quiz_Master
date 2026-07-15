import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../quiz/providers/quiz_provider.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(AppStrings.leaderboard),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Top 3 Section
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.05),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildTopUser(context, 'Saad', '1,850 ${AppStrings.xpSuffix}', 2, 80),
                _buildTopUser(context, 'Areeba', '${quizProvider.totalXP} ${AppStrings.xpSuffix}', 1, 100),
                _buildTopUser(context, 'Zain', '1,420 ${AppStrings.xpSuffix}', 3, 80),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // List Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  AppStrings.globalRanking,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(AppStrings.viewAll),
                ),
              ],
            ),
          ),

          // Leaderboard List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                _buildLeaderboardItem(context, 4, 'Sarah Khan', '1,200 ${AppStrings.xpSuffix}', AppStrings.platinum),
                _buildLeaderboardItem(context, 5, 'Umar Ahmed', '980 ${AppStrings.xpSuffix}', AppStrings.gold),
                _buildLeaderboardItem(context, 6, 'Hira Malik', '850 ${AppStrings.xpSuffix}', AppStrings.gold),
                _buildLeaderboardItem(context, 7, 'Bilal Raza', '720 ${AppStrings.xpSuffix}', AppStrings.silver),
                _buildLeaderboardItem(context, 8, 'Dua Ali', '600 ${AppStrings.xpSuffix}', AppStrings.silver),
              ],
            ),
          ),
        ],
      ),
      // Sticky Current User Rank
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.white24,
              child: Text('1', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.yourCurrentRank, style: TextStyle(color: Colors.white70, fontSize: 12)),
                  Text('Areeba', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
            Text(
              '${quizProvider.totalXP} ${AppStrings.xpSuffix}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopUser(BuildContext context, String name, String xp, int rank, double size) {
    final primaryColor = Theme.of(context).primaryColor;

    return Column(
      children: [
        if (rank == 1) const Icon(Icons.workspace_premium, color: AppColors.accent, size: 32),
        const SizedBox(height: 8),
        Stack(
          alignment: Alignment.topRight,
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: rank == 1 ? AppColors.accent : Colors.grey.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                radius: size / 2,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: size * 0.6, color: primaryColor.withValues(alpha: 0.5)),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: AppColors.primaryBlue,
                shape: BoxShape.circle,
              ),
              child: Text(
                rank.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        Text(xp, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
      ],
    );
  }

  Widget _buildLeaderboardItem(BuildContext context, int rank, String name, String xp, String rankTitle) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              rank.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textGrey),
            ),
          ),
          const CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.backgroundLight,
            child: Icon(Icons.person_outline, size: 20, color: AppColors.primaryBlue),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(rankTitle, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
              ],
            ),
          ),
          Text(
            xp,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
