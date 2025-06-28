import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:focus_fun_app/quizScreen/question.dart';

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
      final List<dynamic> questionsJson = jsonData['questions'];
      questions = questionsJson.map((json) => Question.fromJson(json)).toList();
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
    if (selectedAnswerIndex == questions[currentQuestionIndex].correctAnswerIndex) {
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