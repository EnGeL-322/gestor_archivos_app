import 'package:flutter_test/flutter_test.dart';
import 'package:rfilexplorer/app/app.dart';

void main() {
  testWidgets('starts SAC File Manager app', (tester) async {
    await tester.pumpWidget(const SacFileManagerApp());

    expect(find.text('SAC File Manager'), findsOneWidget);
  });
}
