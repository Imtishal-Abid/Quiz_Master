import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question_model.dart';

class QuizService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Retrieve questions from Firestore
  Future<List<QuestionModel>> getQuestionsForSubject(String subjectTitle) async {
    try {
      final snapshot = await _firestore
          .collection('quizzes')
          .doc(subjectTitle.toLowerCase())
          .collection('questions')
          .get();

      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.map((doc) {
          return QuestionModel.fromMap(doc.data(), doc.id);
        }).toList();
      } else {
        // Fallback to mock data if Firestore has no questions for this subject yet
        return _getMockQuestions(subjectTitle);
      }
    } catch (e) {
      print('Error fetching questions from Firestore: $e');
      return _getMockQuestions(subjectTitle);
    }
  }

  // Save the result of the quiz to Firestore
  Future<void> saveQuizResult(String userId, String subjectTitle, int score, int total) async {
    try {
      await _firestore.collection('users').doc(userId).collection('quiz_history').add({
        'subject': subjectTitle,
        'score': score,
        'total': total,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Error saving quiz result: $e');
    }
  }

  List<QuestionModel> _getMockQuestions(String subjectTitle) {
    return [
      QuestionModel(
        id: 'q1',
        text: 'What is a key concept of $subjectTitle?',
        options: ['Option A', 'Option B', 'Option C', 'Option D'],
        correctOptionIndex: 0,
      ),
      QuestionModel(
        id: 'q2',
        text: 'Which of the following is true about $subjectTitle?',
        options: ['Statement 1', 'Statement 2', 'Statement 3', 'Statement 4'],
        correctOptionIndex: 1,
      ),
      QuestionModel(
        id: 'q3',
        text: 'How does $subjectTitle impact modern applications?',
        options: ['Impact X', 'Impact Y', 'Impact Z', 'None of the above'],
        correctOptionIndex: 2,
      ),
      QuestionModel(
        id: 'q4',
        text: 'In $subjectTitle, what is the best practice?',
        options: ['Practice A', 'Practice B', 'Practice C', 'Practice D'],
        correctOptionIndex: 3,
      ),
      QuestionModel(
        id: 'q5',
        text: 'What is the primary goal of $subjectTitle?',
        options: ['Goal 1', 'Goal 2', 'Goal 3', 'Goal 4'],
        correctOptionIndex: 0,
      ),
    ];
  }
}
