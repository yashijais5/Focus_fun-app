import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../quizScreen/question.dart';

class QuizService {
  List<Question> questions = [];
  int currentQuestionIndex = 0;
  int? selectedAnswerIndex;
  int correctAnswers = 0;
  bool isLoading = true;
  String? errorMessage;

  Future<void> loadQuestions() async {
  try {
    isLoading = true;
    final String jsonString = await rootBundle.loadString('assets/questions.json');
    final Map<String, dynamic> jsonData = jsonDecode(jsonString);

    questions = [];

    for (var level in jsonData['levels']) {
      for (var round in level['rounds']) {
        final questionsJson = round['questions'] as List<dynamic>;
        questions.addAll(questionsJson.map((q) => Question.fromJson(q as Map<String, dynamic>)));
      }
    }

    isLoading = false;
  } catch (e) {
    isLoading = false;
    errorMessage = 'Error loading questions: $e';
  }
}
  void selectAnswer(int index) {
    selectedAnswerIndex = index;
  }

  bool validateAnswer() {
    return selectedAnswerIndex != null;
  }

  void submitAnswer() {
    if (selectedAnswerIndex == questions[currentQuestionIndex].answer) {
      correctAnswers++;
    }
  }

  bool hasNextQuestion() {
    return currentQuestionIndex < questions.length - 1;
  }

  void nextQuestion() {
    if (hasNextQuestion()) {
      currentQuestionIndex++;
      selectedAnswerIndex = null;
    }
  }

  void resetQuiz() {
    currentQuestionIndex = 0;
    selectedAnswerIndex = null;
    correctAnswers = 0;
    isLoading = true;
    errorMessage = null;
  }

  int getTotalQuestions() {
    return questions.length;
  }

  int getCorrectAnswers() {
    return correctAnswers;
  }
}
