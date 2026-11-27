/// Helper to build clean English or বাংলা WhatsApp / Telegram share captions
/// that pair with exported PNG cards.
class ShareCardCaption {
  const ShareCardCaption._();

  static String score({
    required String appName,
    required String scoreText,
    String? quizTitle,
    String? playStoreUrl,
    bool bangla = false,
  }) {
    final buf = StringBuffer();
    if (bangla) {
      buf.write('আমি $appName-এ $scoreText পেয়েছি!');
      if (quizTitle != null && quizTitle.isNotEmpty) {
        buf.write(' ($quizTitle)');
      }
      buf.write(' তুমি কি এর চেয়ে ভালো পারবে?');
    } else {
      buf.write('I scored $scoreText on $appName!');
      if (quizTitle != null && quizTitle.isNotEmpty) {
        buf.write(' ($quizTitle)');
      }
      buf.write(' Can you beat my score?');
    }
    if (playStoreUrl != null && playStoreUrl.isNotEmpty) {
      buf.write('\n$playStoreUrl');
    }
    return buf.toString();
  }

  static String jobAlert({
    required String appName,
    required String postTitle,
    required String lastDateText,
    String? playStoreUrl,
    bool bangla = false,
  }) {
    final buf = StringBuffer();
    if (bangla) {
      buf.write('নতুন চাকরির খবর: $postTitle\nশেষ তারিখ: $lastDateText\n$appName অ্যাপে বিস্তারিত দেখুন');
    } else {
      buf.write('Job Alert: $postTitle\nLast Date: $lastDateText\nCheck full details on $appName');
    }
    if (playStoreUrl != null && playStoreUrl.isNotEmpty) {
      buf.write('\n$playStoreUrl');
    }
    return buf.toString();
  }
}
