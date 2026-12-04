import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gunadarma_hackathon/screens/marketplace_screen.dart';

void main() {
  testWidgets('cart opens and shows added item', (tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: MarketplaceScreen())));
    await tester.pump();

    await tester.tap(find.text('Buy').first);
    await tester.pump();
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Your Cart'), findsOneWidget);
    expect(find.text('Checkout'), findsOneWidget);
  });
}
