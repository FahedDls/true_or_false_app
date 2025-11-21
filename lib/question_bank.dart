import 'questions.dart';

class QuestBank {
  int _questNum = 0;

  final List<Question> _questGroup = [
    Question(
      q: 'عدد كواكب المجموعة الشمسية هو 8 ؟',
      i: 'images/image-1.jpg',
      a: true,
    ),
    Question(q: 'القطط هي حيوانات لاحمة ؟', i: 'images/image-2.jpg', a: true),
    Question(
      q: 'الصين تقع في قارة أفريقيا ؟',
      i: 'images/image-3.jpg',
      a: false,
    ),
    Question(q: 'الارض تعتبر نجم ؟', i: 'images/image-4.jpg', a: false),
    Question(
      q: 'بإستطاعة الإنسان البقاء على قيد الحياة بدون أكل اللحوم',
      i: 'images/image-5.jpg',
      a: true,
    ),
    Question(
      q: 'الشمس تدور حول الأرض والأرض تدور حول القمر',
      i: 'images/image-6.jpg',
      a: false,
    ),
    Question(q: 'الحيوانات لا تشعر بالألم', i: 'images/image-7.jpg', a: false),
  ];

  void nextQuest() {
    if (_questNum < _questGroup.length - 1) {
      _questNum++;
    }
  }

  String getQuestQuestText() {
    return _questGroup[_questNum].questText;
  }

  String getQuestQuestImage() {
    return _questGroup[_questNum].questImage;
  }

  bool getQuestQuestAnswer() {
    return _questGroup[_questNum].questAnswer;
  }

  bool isFinished() {
    if (_questNum >= _questGroup.length - 1) {
      return true;
    } else {
      return false;
    }
  }

  void reset() {
    _questNum = 0;
  }

  int maxNumOfQuest() {
    return _questGroup.length;
  }
}
