import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../providers/quiz_provider.dart';
import 'quiz_result_screen.dart';

class ActiveQuizScreen extends StatefulWidget {
  final String subjectTitle;
  final Color subjectColor;

  const ActiveQuizScreen({
    Key? key,
    required this.subjectTitle,
    required this.subjectColor,
  }) : super(key: key);

  @override
  State<ActiveQuizScreen> createState() => _ActiveQuizScreenState();
}

class _ActiveQuizScreenState extends State<ActiveQuizScreen> {
  @override
  void initState() {
    super.initState();
    // Load questions when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<QuizProvider>(context, listen: false).loadQuestions(widget.subjectTitle);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: widget.subjectColor,
        elevation: 0,
        title: Text(widget.subjectTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Consumer<QuizProvider>(
        builder: (context, quizProvider, child) {
          if (quizProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (quizProvider.questions.isEmpty) {
            return const Center(child: Text(AppStrings.noQuestions));
          }

          final question = quizProvider.currentQuestion;

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Progress Indicator
                LinearProgressIndicator(
                  value: (quizProvider.currentIndex + 1) / quizProvider.questions.length,
                  backgroundColor: widget.subjectColor.withValues(alpha: 0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(widget.subjectColor),
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(10),
                ),
                const SizedBox(height: 20),

                // Question Tracker
                Text(
                  '${AppStrings.questionTracker} ${quizProvider.currentIndex + 1}/${quizProvider.questions.length}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                const SizedBox(height: 30),

                // Question Text
                Text(
                  question.text,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 40),

                // Options
                Expanded(
                  child: ListView.builder(
                    itemCount: question.options.length,
                    itemBuilder: (context, index) {
                      final isSelected = quizProvider.selectedOptionIndex == index;
                      final isCorrect = question.correctOptionIndex == index;
                      final isAnswered = quizProvider.isAnswered;

                      Color buttonColor = Theme.of(context).cardColor;
                      Color borderColor = Colors.grey.withValues(alpha: 0.3);
                      Color textColor = Theme.of(context).textTheme.bodyLarge!.color!;

                      if (isAnswered) {
                        if (isCorrect) {
                          buttonColor = Colors.green.withValues(alpha: 0.2);
                          borderColor = Colors.green;
                        } else if (isSelected && !isCorrect) {
                          buttonColor = Colors.red.withValues(alpha: 0.2);
                          borderColor = Colors.red;
                        }
                      } else if (isSelected) {
                        buttonColor = widget.subjectColor.withValues(alpha: 0.2);
                        borderColor = widget.subjectColor;
                      }

                      return GestureDetector(
                        onTap: () => quizProvider.selectOption(index),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          decoration: BoxDecoration(
                            color: buttonColor,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: borderColor, width: 2),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  question.options[index],
                                  style: TextStyle(fontSize: 16, color: textColor),
                                ),
                              ),
                              if (isAnswered && isCorrect)
                                const Icon(Icons.check_circle, color: Colors.green)
                              else if (isAnswered && isSelected && !isCorrect)
                                const Icon(Icons.cancel, color: Colors.red)
                              else if (isSelected)
                                Icon(Icons.radio_button_checked, color: widget.subjectColor)
                              else
                                const Icon(Icons.radio_button_off, color: Colors.grey),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Submit / Next Button
                ElevatedButton(
                  onPressed: quizProvider.selectedOptionIndex == null
                      ? null
                      : () {
                          if (!quizProvider.isAnswered) {
                            quizProvider.submitAnswer();
                          } else {
                            if (quizProvider.isLastQuestion) {
                              quizProvider.finishQuiz('dummy_user', widget.subjectTitle);
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => QuizResultScreen(
                                    score: quizProvider.score,
                                    total: quizProvider.questions.length,
                                    subjectColor: widget.subjectColor,
                                    subjectTitle: widget.subjectTitle,
                                  ),
                                ),
                              );
                            } else {
                              quizProvider.nextQuestion();
                            }
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.subjectColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    !quizProvider.isAnswered
                        ? AppStrings.submitAnswer
                        : (quizProvider.isLastQuestion ? AppStrings.finishQuiz : AppStrings.nextQuestion),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
