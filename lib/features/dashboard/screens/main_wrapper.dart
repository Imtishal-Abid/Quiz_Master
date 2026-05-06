import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import 'dashboard_screen.dart';
import '../../user/screens/leaderboard_screen.dart';
import '../../analytics/screens/progress_analytics_screen.dart';
import '../../user/screens/profile_screen.dart';
import '../../user/screens/settings_screen.dart';
import '../../auth/services/auth_service.dart';
import '../../auth/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../main.dart';
import '../../quiz/screens/quiz_history_screen.dart';
import '../../quiz/providers/quiz_provider.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const DashboardScreen(),
    const LeaderboardScreen(),
    const ProgressAnalyticsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      // Premium Global AppBar
      appBar: AppBar(
        title: const Text(
          'QUIZ MASTER',
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2),
        ),
        actions: [
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeNotifier,
            builder: (context, themeMode, child) {
              final isDark = themeMode == ThemeMode.dark;
              return IconButton(
                icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
                onPressed: () {
                  themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
                },
              );
            },
          ),
        ],
      ),

      // Professional Drawer for advanced settings and features
      drawer: _buildDrawer(context),

      // Body Content
      body: _pages[_currentIndex],

      // Elegant Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() => _currentIndex = index);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Theme.of(context).cardColor,
          selectedItemColor: AppColors.primaryBlue,
          unselectedItemColor: AppColors.textGrey,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.leaderboard_rounded), label: 'Ranks'),
            BottomNavigationBarItem(icon: Icon(Icons.analytics_rounded), label: 'Progress'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);
    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          // Drawer Header Space
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 24, left: 24, right: 24),
            decoration: const BoxDecoration(
              color: AppColors.primaryBlue,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person_rounded, color: AppColors.primaryBlue, size: 40),
                ),
                const SizedBox(height: 16),
                Text(
                  FirebaseAuth.instance.currentUser?.displayName ?? 'Student',
                  style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Level ${quizProvider.currentLevel} Scholar • ${quizProvider.userRank}',
                  style: const TextStyle(color: AppColors.primarySoftBlue, fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                _drawerItem(
                  icon: Icons.history_rounded,
                  title: 'Quiz History',
                  onTap: () {
                    Navigator.pop(context); // Close drawer
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizHistoryScreen()));
                  },
                ),
                _drawerItem(icon: Icons.create_rounded, title: 'Teacher Settings', onTap: () {}),
                _drawerItem(icon: Icons.share_rounded, title: 'Share Results', onTap: () {}),
                _drawerItem(icon: Icons.shield_rounded, title: 'Badges & Rewards', onTap: () {}),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                  child: Divider(color: Color(0xFFE0E0E0)),
                ),
                _drawerItem(icon: Icons.wifi_off_rounded, title: 'Offline Mode', isToggle: true, onTap: () {}),
                _drawerItem(
                  icon: Icons.settings_rounded,
                  title: 'App Settings',
                  onTap: () {
                    Navigator.pop(context); // Close drawer
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
                  },
                ),
              ],
            ),
          ),

          // Secure Logout logic
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: ElevatedButton.icon(
              onPressed: () async {
                await AuthService().logout();
                if (context.mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                  );
                }
              },
              icon: const Icon(Icons.logout_rounded, color: Colors.white),
              label: const Text('LOGOUT', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.wrongRed,
                minimumSize: const Size(double.infinity, 54),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _drawerItem({required IconData icon, required String title, required VoidCallback onTap, bool isToggle = false}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
      leading: Icon(icon, color: AppColors.primaryLight, size: 26),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: Theme.of(context).textTheme.bodyMedium?.color, fontSize: 15)),
      trailing: isToggle
          ? Switch(value: true, onChanged: (v){}, activeColor: AppColors.primary, activeTrackColor: AppColors.accent)
          : Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textGrey.withValues(alpha: 0.5)),
      onTap: onTap,
    );
  }
}
