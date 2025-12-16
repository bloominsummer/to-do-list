
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/app.dart';
import 'package:myapp/src/ui/screens/auth/login_screen.dart';

void main() {
  testWidgets('Renders LoginScreen initially', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App());

    // Verify that LoginScreen is rendered.
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
