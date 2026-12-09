import 'package:flutter/material.dart' show Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:sanad_showcase/customer/widgets/status_badge.dart';
import 'package:sanad_showcase/main.dart';
import 'package:sanad_showcase/provider/widgets/request_card.dart';

void main() {
  testWidgets('customer booking flows to provider and admin', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 720));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const SanadShowcase());
    await tester.tap(find.text('Home cleaning'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm booking'));
    await tester.pumpAndSettle();

    expect(tester.widget<StatusBadge>(find.byType(StatusBadge)).status,
        OrderStatus.waitingAcceptance);

    await tester.tap(find.text('Provider'));
    await tester.pumpAndSettle();
    expect(find.byType(RequestCard), findsOneWidget);
    await tester.ensureVisible(find.text('Accept request'));
    await tester.tap(find.text('Accept request'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Admin'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Complete booking'));
    await tester.pumpAndSettle();
    expect(tester.widget<StatusBadge>(find.byType(StatusBadge)).status,
        OrderStatus.completed);
  });
}
