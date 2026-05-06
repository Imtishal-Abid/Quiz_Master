import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../auth/services/auth_service.dart';
import '../../auth/screens/login_screen.dart';
import '../../../main.dart';
import '../../../core/widgets/custom_loading_overlay.dart';
import 'terms_and_conditions_screen.dart';
import 'about_us_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _offlineMode = false;
  bool _darkMode = false;
  bool _sounds = true;

  @override
  void initState() {
    super.initState();
    // Default the setting toggler to whatever the global theme is currently at
    _darkMode = themeNotifier.value == ThemeMode.dark;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('App Settings', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: AppColors.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSectionHeader('PREFERENCES'),
          _buildSwitchTile(
            title: 'Push Notifications',
            icon: Icons.notifications_active_rounded,
            value: _notifications,
            onChanged: (val) {
              setState(() => _notifications = val);
              _showSnack(val ? 'Push Notifications Enabled' : 'Push Notifications Disabled');
            },
          ),
          _buildSwitchTile(
            title: 'Offline Mode (Auto-download)',
            icon: Icons.cloud_download_rounded,
            value: _offlineMode,
            onChanged: (val) {
              setState(() => _offlineMode = val);
              _showSnack(val ? 'Offline Mode Enabled' : 'Offline Mode Disabled');
            },
          ),
          _buildSwitchTile(
            title: 'Dark Theme',
            icon: Icons.dark_mode_rounded,
            value: _darkMode,
            onChanged: (val) {
              setState(() => _darkMode = val);
              // Activate global dart logic
              themeNotifier.value = val ? ThemeMode.dark : ThemeMode.light;
            },
          ),
          _buildSwitchTile(
            title: 'Quiz Sound Effects',
            icon: Icons.volume_up_rounded,
            value: _sounds,
            onChanged: (val) {
              setState(() => _sounds = val);
              _showSnack(val ? 'Sounds Enabled' : 'Sounds Disabled');
            },
          ),

          const SizedBox(height: 24),
          _buildSectionHeader('ACCOUNT'),
          _buildActionTile(title: 'Edit Profile', icon: Icons.person_outline_rounded, onTap: () {}),
          _buildActionTile(title: 'Change Password', icon: Icons.lock_outline_rounded, onTap: () {}),
          _buildActionTile(title: 'University Identity', icon: Icons.school_rounded, onTap: () {}),

          const SizedBox(height: 24),
          _buildSectionHeader('ABOUT QUIZ MASTER'),
          _buildActionTile(title: 'Terms & Conditions', icon: Icons.description_outlined, onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsAndConditionsScreen()));
          }),
          _buildActionTile(title: 'About Us', icon: Icons.info_outline_rounded, onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutUsScreen()));
          }),
          _buildActionTile(title: 'Check for Updates', icon: Icons.system_update_alt_rounded, onTap: () async {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => const Scaffold(
                backgroundColor: Colors.transparent,
                body: CustomLoadingOverlay(message: 'Checking for updates...'),
              ),
            );
            await Future.delayed(const Duration(seconds: 2));
            if (context.mounted) {
              Navigator.pop(context); // Close dialog
              _showSnack('Quiz Master is up to date!');
            }
          }),

          const SizedBox(height: 48),
          ElevatedButton.icon(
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
            label: const Text('SIGN OUT', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.wrongRed,
              padding: const EdgeInsets.symmetric(vertical: 18),
              elevation: 4,
              shadowColor: AppColors.wrongRed.withValues(alpha: 0.4),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          duration: const Duration(seconds: 2),
        )
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4),
      child: Text(
        title,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.primaryLight, letterSpacing: 1.5),
      ),
    );
  }

  Widget _buildSwitchTile({required String title, required IconData icon, required bool value, required Function(bool) onChanged}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: isDark ? Colors.black26 : AppColors.primary.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: theme.textTheme.bodyMedium?.color, fontSize: 15)),
        secondary: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: isDark ? Colors.black12 : AppColors.surfaceLight, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: AppColors.accent, size: 22),
        ),
        activeColor: AppColors.accent,
      ),
    );
  }

  Widget _buildActionTile({required String title, required IconData icon, required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: Theme.of(context).textTheme.bodyMedium?.color, fontSize: 15)),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: AppColors.primary, size: 22),
        ),
        trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textGrey.withValues(alpha: 0.5)),
      ),
    );
  }
}
