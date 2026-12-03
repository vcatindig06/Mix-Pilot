import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mix_pilot/app/mix_pilot_app.dart';

void main() {
  testWidgets('renders the app shell and labels unimplemented mixer control',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MixPilotApp()),
    );

    expect(find.text('Your live sound workspace'), findsOneWidget);
    expect(find.text('Soundcraft Ui12'), findsOneWidget);

    await tester.tap(find.text('Mixer'));
    await tester.pumpAndSettle();

    expect(find.text('Protocol adapter not implemented'), findsOneWidget);
    expect(
      find.textContaining('network connection, live telemetry'),
      findsOneWidget,
    );
  });
}
