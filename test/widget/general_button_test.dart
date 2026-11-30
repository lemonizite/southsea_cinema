import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/widgets/general_button.dart';

void main() {
  testWidgets('GeneralButton widget tests', (WidgetTester tester) async {
    bool wasTapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: GeneralButton(
            label: 'I\'m a test button!',
            onPressed: () => wasTapped = true,
          ),
        ),
      ),
    );
    expect(find.text('I\'m a test button!'), findsOneWidget);

    await tester.tap(find.text('I\'m a test button!'));
    await tester.pump();

    expect(wasTapped, true);
  });
}
