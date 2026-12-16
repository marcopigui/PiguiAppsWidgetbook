import 'package:flutter_test/flutter_test.dart';
import 'package:pigui_widgetbook/widgetbook_app.dart';

void main() {
  testWidgets('the Widgetbook catalogue starts without errors', (tester) async {
    await tester.pumpWidget(const PiguiWidgetbookApp());
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
