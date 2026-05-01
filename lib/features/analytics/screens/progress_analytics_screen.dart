import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ProgressAnalyticsScreen extends StatelessWidget {
  const ProgressAnalyticsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Center(
          child: Text(
              "Progress & Analytics Screen\n(Coming Soon)",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.primary, fontSize: 24, fontWeight: FontWeight.bold)
          )
      ),
    );
  }
}
