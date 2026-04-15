import 'package:flutter_test/flutter_test.dart';
import 'package:meetup/src/app/meetup_app.dart';

void main() {
  testWidgets('app shell loads', (tester) async {
    await tester.pumpWidget(const MeetupApp());
    expect(find.text('Join in a few taps'), findsOneWidget);
  });
}
