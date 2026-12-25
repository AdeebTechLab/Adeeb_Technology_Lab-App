import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:adeeb_technology_lab/main.dart';

void main() {
  testWidgets('App should render', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AdeebTechLabApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Adeeb Tech Lab'), findsOneWidget);
  });
}
