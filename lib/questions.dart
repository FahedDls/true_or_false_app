class Question {
  late String questText;
  late String questImage;
  late bool questAnswer;

  Question({required String q, required String i, required bool a}) {
    questText = q;
    questImage = i;
    questAnswer = a;
  }
}
