import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../quiz/screens/quiz_start_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  String _getGreeting() {
    var hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }

  String _getName() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null && user.displayName != null && user.displayName!.isNotEmpty) {
      return user.displayName!.split(' ')[0];
    }
    return 'Student';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_getGreeting(), style: TextStyle(color: AppColors.textGrey.withValues(alpha: 0.8), fontSize: 14, fontWeight: FontWeight.bold)),
                  Text(
                      _getName(),
                      style: TextStyle(
                          color: Theme.of(context).brightness == Brightness.dark ? Colors.white : AppColors.primary,
                          fontSize: 24,
                          fontWeight: FontWeight.w900
                      )
                  ),
                ],
              ),
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.accent.withValues(alpha: 0.2),
                child: const Icon(Icons.person, color: AppColors.accent, size: 28),
              )
            ],
          ),
          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.35),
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
                        'Daily Practice',
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'You are on a 5-day streak! Keep up the great work 🔥',
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13, height: 1.4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: AppColors.accent.withValues(alpha: 0.4), blurRadius: 15, offset: const Offset(0, 5))
                      ]
                  ),
                  child: const Icon(Icons.play_arrow_rounded, color: AppColors.primary, size: 36),
                )
              ],
            ),
          ),
          const SizedBox(height: 36),

          // Leaderboard Banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.accent.withValues(alpha: 0.3), width: 2),
            ),
            child: Row(
              children: [
                const Icon(Icons.emoji_events_rounded, color: AppColors.accent, size: 30),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Global Rank: #420', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Theme.of(context).primaryColor)),
                      const Text('Top 5% of all students', style: TextStyle(fontSize: 12, color: AppColors.textGrey, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.primaryLight),
              ],
            ),
          ),
          const SizedBox(height: 36),

          // Subject Selection Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Explore Subjects',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
              ),
              TextButton(
                  onPressed: () {},
                  child: const Text('See All', style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold))
              )
            ],
          ),
          const SizedBox(height: 16),

          // Categories Grid
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.9,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildSubjectCard(context,
                  title: 'Analysis of Algorithms',
                  subtitle: 'CS365_S26_A',
                  instructor: 'Dr. Naveed Anwar Butt',
                  icon: Icons.analytics_rounded,
                  color: const Color(0xFF4A90E2)
              ),
              _buildSubjectCard(context,
                  title: 'Mobile App Development',
                  subtitle: 'CS407_S26_A',
                  instructor: 'Mr. Ehtisham Rasheed',
                  icon: Icons.phone_android_rounded,
                  color: const Color(0xFF50E3C2)
              ),
              _buildSubjectCard(context,
                  title: 'Machine Learning',
                  subtitle: 'CS447_S26_A',
                  instructor: 'Dr. Zafar Mehmood Khattak',
                  icon: Icons.psychology_rounded,
                  color: const Color(0xFFF5A623)
              ),
              _buildSubjectCard(context,
                  title: 'Compiler Construction',
                  subtitle: 'CS462_S26_A',
                  instructor: 'Dr. Saliha Zahoor',
                  icon: Icons.code_rounded,
                  color: const Color(0xFF9013FE)
              ),
              _buildSubjectCard(context,
                  title: 'Human Computer Interaction',
                  subtitle: 'CS464_S26_A',
                  instructor: 'Dr. Umer Shoaib',
                  icon: Icons.touch_app_rounded,
                  color: const Color(0xFFE91E63)
              ),
              _buildSubjectCard(context,
                  title: 'Business Report Writing',
                  subtitle: 'MGT320_S26_VA',
                  instructor: 'Mr. Amir Mehmood',
                  icon: Icons.description_rounded,
                  color: const Color(0xFF4CAF50)
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSubjectCard(BuildContext context, {required String title, required String subtitle, required String instructor, required IconData icon, required Color color}) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QuizStartScreen(
                  subjectTitle: title,
                  subjectIcon: icon,
                  subjectColor: color,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 30, color: color),
                ),
                const SizedBox(height: 12),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textGrey.withValues(alpha: 0.6)),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.bodyMedium?.color, height: 1.2),
                ),
                const SizedBox(height: 6),
                Text(
                  instructor,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
