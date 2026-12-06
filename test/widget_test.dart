import 'package:flutter_test/flutter_test.dart';
import 'package:my_spare/main.dart';

void main() {
  testWidgets('shows My Spare home screen', (tester) async {
    await tester.pumpWidget(const MySpareApp());
    expect(find.text('My Spare'), findsOneWidget);
    expect(find.text('أحدث الإعلانات'), findsOneWidget);
  });
}
