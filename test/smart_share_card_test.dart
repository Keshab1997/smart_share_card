import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_share_card/smart_share_card.dart';

void main() {
  const brand = ShareCardBrand(
    appName: 'Quizbaaz',
    tagline: 'Daily Practice & Live Quizzes',
    footerCta: 'Download Quizbaaz on Google Play',
  );

  testWidgets('ScoreShareCard renders and captures valid PNG bytes',
      (tester) async {
    final controller = SmartShareCardController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SmartShareCardCanvas(
              controller: controller,
              child: const ScoreShareCard(
                brand: brand,
                scoreText: '9 / 10',
                quizTitle: 'West Bengal GK Set #4',
                accuracyText: '90%',
                challengeText: 'তুমি কি এর চেয়ে ভালো পারবে?',
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Quizbaaz'), findsOneWidget);
    expect(find.text('9 / 10'), findsOneWidget);
    expect(find.text('90%'), findsOneWidget);

    final bytes = await tester.runAsync(() => controller.capturePng(pixelRatio: 1.5));
    expect(bytes, isNotNull);
    expect(bytes!.length, greaterThan(200));
    // Verify PNG magic signature: 89 50 4E 47
    expect(bytes.sublist(0, 4), equals([0x89, 0x50, 0x4E, 0x47]));
  });

  testWidgets('JobAlertShareCard, SummaryShareCard & StreakShareCard render cleanly',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                JobAlertShareCard(
                  brand: ShareCardBrand(appName: 'Karmopath'),
                  postTitle: 'WBPSC Clerkship Recruitment',
                  organization: 'Public Service Commission, WB',
                  vacancies: '5,000+ Vacancies',
                  qualification: 'Madhyamik Pass',
                  lastDateText: 'Last Date: 20 Dec 2026',
                ),
                SummaryShareCard(
                  brand: ShareCardBrand(appName: 'Khoroch Diary'),
                  title: 'November 2026 Expense',
                  headlineValue: '₹18,450',
                  items: {'Food': '₹6,200', 'Transport': '₹2,150'},
                ),
                StreakShareCard(
                  brand: ShareCardBrand(appName: 'SpeakEasy'),
                  streakLabel: '14 Days Streak!',
                  subtitle: 'Practiced English speaking every day',
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text('WBPSC Clerkship Recruitment'), findsOneWidget);
    expect(find.text('₹18,450'), findsOneWidget);
    expect(find.text('14 Days Streak!'), findsOneWidget);
  });

  test('ShareCardCaption generates EN and Bangla share captions', () {
    final bn = ShareCardCaption.score(
      appName: 'Quizbaaz',
      scoreText: '৯/১০',
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.keshab.quizbaaz',
      bangla: true,
    );
    expect(bn, contains('৯/১০'));
    expect(bn, contains('play.google.com'));

    final job = ShareCardCaption.jobAlert(
      appName: 'Karmopath',
      postTitle: 'WBPSC Clerkship',
      lastDateText: '20 Dec 2026',
      bangla: true,
    );
    expect(job, contains('নতুন চাকরির খবর'));
    expect(job, contains('WBPSC Clerkship'));
  });
}
