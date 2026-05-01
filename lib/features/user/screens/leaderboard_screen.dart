import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Center(
          child: Text(
              "Leaderboard Screen\n(Coming Soon)",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.primary, fontSize: 24, fontWeight: FontWeight.bold)
          )
      ),
    );
  }
}
