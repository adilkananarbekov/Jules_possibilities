import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinterest_clone/main.dart';
import 'package:pinterest_clone/main_layout.dart';

void main() {
  testWidgets('App renders MainLayout', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: PinterestCloneApp()));

    // Verify that MainLayout is present
    expect(find.byType(MainLayout), findsOneWidget);

    // Verify that the BottomNavigationBar is present
    expect(find.byType(BottomAppBar), findsNothing); // It's not a BottomAppBar, it's a container in row
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Boards'), findsOneWidget);
  });
}
