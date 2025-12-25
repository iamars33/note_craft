class Constants {
  static const String baseTranslateUrl =
      'https://www.googleapis.com/language/translate/v2?';

  static const String apiKey = 'AIzaSyABgOCFzTGfQAVGbXsLRXjbjPtKACJFHVA';
  static const String baseUrl = 'https://jdsapt.com/dictionary_app/public/api';

  static const historyKey = 'search_history';

  // end_points
  static const String signIn = '/student/login';
  static const String signUp = '/student/register';
  static const String getSuggestions = '/get-word';
  // static const String wordDetail = '/word-detail';
  static const String wordDetail = '/dictionary-store';
  static const String saveWord = '/save-word';
  static const String removeWord = '/remove-word';
  static const String getWords = '/get-save-words';
  static const String randomWords = '/words-random';

  // for quiz
  static const String quizzes = '/quizzes';
  static const String updateLevel = '/update-user-level';
  static const String submitAns = '/submit-quiz-answer';
}
//https://translation.googleapis.com/language/translate/v2?target=ur&key=AIzaSyABgOCFzTGfQAVGbXsLRXjbjPtKACJFHVA&q=$girl
