import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Center(
          child: Text(
              "Profile Screen\n(Coming Soon)",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.primary, fontSize: 24, fontWeight: FontWeight.bold)
          )
      ),
    );
  }
}
