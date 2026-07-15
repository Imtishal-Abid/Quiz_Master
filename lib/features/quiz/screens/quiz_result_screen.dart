import 'package:flutter/material.dart';
import '../../dashboard/screens/main_wrapper.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../models/question_model.dart';
import 'review_answers_screen.dart';

class QuizResultScreen extends StatelessWidget {
  final int score;
  final int total;
  final Color subjectColor;
  final String subjectTitle;
  final List<QuestionModel>? questions;
  final List<int?>? userAnswers;

  const QuizResultScreen({
    Key? key,
    required this.score,
    required this.total,
    required this.subjectColor,
    required this.subjectTitle,
    this.questions,
    this.userAnswers,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double percentage = total > 0 ? score / total : 0;
    final primaryColor = Theme.of(context).primaryColor;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    String feedbackTitle = '';
    String feedbackSubtitle = '';
    Color statusColor;

    if (percentage >= 0.8) {
      feedbackTitle = AppStrings.excellentPerformance;
      feedbackSubtitle = AppStrings.excellentFeedback;
      statusColor = AppColors.correctGreen;
    } else if (percentage >= 0.6) {
      feedbackTitle = AppStrings.goodResult;
      feedbackSubtitle = AppStrings.goodFeedback;
      statusColor = AppColors.accent;
    } else {
      feedbackTitle = AppStrings.needsReview;
      feedbackSubtitle = AppStrings.needsReviewFeedback;
      statusColor = AppColors.wrongRed;
    }

    final int incorrect = total - score;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(AppStrings.assessmentReport),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Academic Subject Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.surfaceDark : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.school_outlined, color: primaryColor, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subjectTitle,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const Text(
                            AppStrings.finalAssessment,
                            style: TextStyle(color: AppColors.textGrey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Score Visualization
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 200,
                      height: 200,
                      child: CircularProgressIndicator(
                        value: percentage,
                        strokeWidth: 14,
                        backgroundColor: primaryColor.withValues(alpha: 0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          '${(percentage * 100).toInt()}%',
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: isDark ? Colors.white : AppColors.textNearBlack,
                            fontSize: 48,
                          ),
                        ),
                        const Text(
                          AppStrings.scoreLabel,
                          style: TextStyle(
                            color: AppColors.textGrey,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Feedback Section
              Text(
                feedbackTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  feedbackSubtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textGrey, height: 1.5),
                ),
              ),

              const SizedBox(height: 40),

              // Statistics Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.surfaceDark : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                ),
                child: Column(
                  children: [
                    _buildStatItem(context, AppStrings.questions, total.toString(), Icons.format_list_numbered, primaryColor),
                    const Divider(height: 32),
                    _buildStatItem(context, AppStrings.correct, score.toString(), Icons.check_circle_outline, AppColors.correctGreen),
                    const Divider(height: 32),
                    _buildStatItem(context, AppStrings.incorrect, incorrect.toString(), Icons.highlight_off, AppColors.wrongRed),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Action Buttons
              ElevatedButton(
                onPressed: () {
                  if (questions == null || userAnswers == null || questions!.isEmpty) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReviewAnswersScreen(
                        subjectTitle: subjectTitle,
                        questions: questions!,
                        userAnswers: userAnswers!,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text(AppStrings.reviewAnswers, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const MainWrapper()),
                        (route) => false,
                  );
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  side: BorderSide(color: primaryColor, width: 2),
                  foregroundColor: primaryColor,
                ),
                child: const Text(AppStrings.returnHome, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String label, String value, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 16),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ],
    );
  }
}
