import 'package:flutter/material.dart';
import '../models/question_model.dart';
import '../services/quiz_service.dart';

class QuizProvider extends ChangeNotifier {
  final QuizService _quizService = QuizService();

  List<QuestionModel> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  bool _isLoading = false;
  int? _selectedOptionIndex;
  bool _isAnswered = false;
  List<int?> _userAnswers = [];

  List<QuestionModel> get questions => _questions;
  int get currentIndex => _currentIndex;
  int get score => _score;
  bool get isLoading => _isLoading;
  int? get selectedOptionIndex => _selectedOptionIndex;
  bool get isAnswered => _isAnswered;
  List<int?> get userAnswers => _userAnswers;

  QuestionModel get currentQuestion => _questions[_currentIndex];
  bool get isLastQuestion => _currentIndex == _questions.length - 1;

  Future<void> loadQuestions(String subjectTitle) async {
    _isLoading = true;
    _currentIndex = 0;
    _score = 0;
    _selectedOptionIndex = null;
    _isAnswered = false;
    _userAnswers = [];
    notifyListeners();

    _questions = await _quizService.getQuestionsForSubject(subjectTitle);

    _isLoading = false;
    notifyListeners();
  }

  void selectOption(int index) {
    if (_isAnswered) return; // Prevent changing answer after submission
    _selectedOptionIndex = index;
    notifyListeners();
  }

  void submitAnswer() {
    if (_selectedOptionIndex == null || _isAnswered) return;

    _isAnswered = true;
    _userAnswers.add(_selectedOptionIndex);
    if (_selectedOptionIndex == currentQuestion.correctOptionIndex) {
      _score++;
    }
    notifyListeners();
  }

  void nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
      _selectedOptionIndex = null;
      _isAnswered = false;
      notifyListeners();
    }
  }

  // In-memory quiz history (fallback/immediate UI update)
  List<Map<String, dynamic>> _quizHistory = [];

  List<Map<String, dynamic>> get quizHistory => _quizHistory;

  Future<void> finishQuiz(String userId, String subjectTitle) async {
    // Add to local history immediately for UI
    String status = 'Needs Work';
    double percentage = _questions.isEmpty ? 0 : _score / _questions.length;
    if (percentage >= 0.8) status = 'Excellent';
    else if (percentage >= 0.6) status = 'Good';

    _quizHistory.insert(0, {
      'title': subjectTitle,
      'date': DateTime.now().toString().substring(0, 10), // e.g., 2026-05-02
      'score': _score.toString(),
      'total': _questions.length.toString(),
      'status': status,
      'questions': List<QuestionModel>.from(_questions),
      'userAnswers': List<int?>.from(_userAnswers),
    });
    notifyListeners();

    // Try saving to Firebase
    try {
      await _quizService.saveQuizResult(userId, subjectTitle, _score, _questions.length);
    } catch (e) {
      print('Firebase save error: $e');
    }
  }

  void clearHistory() {
    _quizHistory.clear();
    notifyListeners();
  }

  // --- USER PROGRESS LOGIC ---

  int get totalXP {
    int total = 0;
    for (var quiz in _quizHistory) {
      total += int.parse(quiz['score'] ?? '0') * 10;
    }
    return total;
  }

  int get currentLevel => (totalXP / 100).floor() + 1;

  double get levelProgress {
    return (totalXP % 100) / 100;
  }

  String get userRank {
    int xp = totalXP;
    if (xp >= 2000) return 'Diamond';
    if (xp >= 1000) return 'Platinum';
    if (xp >= 500) return 'Gold';
    if (xp >= 200) return 'Silver';
    return 'Bronze';
  }

  int get totalQuizzesTaken => _quizHistory.length;

  double get averageAccuracy {
    if (_quizHistory.isEmpty) return 0.0;
    double totalPercentage = 0;
    for (var quiz in _quizHistory) {
      int score = int.parse(quiz['score'] ?? '0');
      int total = int.parse(quiz['total'] ?? '1');
      totalPercentage += score / total;
    }
    return totalPercentage / _quizHistory.length;
  }
}
