import 'package:classwork3/app.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Bottom navigation opens student details and confirms deletion', (
    tester,
  ) async {
    await tester.pumpWidget(const ClassworkApp());

    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.text('Number 1'), findsOneWidget);
    expect(find.text('Aarav Sharma'), findsNothing);

    await tester.tap(find.byIcon(Icons.people_outline));
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Remove').first);
    await tester.pumpAndSettle();
    expect(find.text('Remove student?'), findsOneWidget);
    expect(find.text('Delete Aarav Sharma?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Remove').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove').last);
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsNothing);
  });
}
