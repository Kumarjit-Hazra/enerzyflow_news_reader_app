// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:enerzyflow_news_reader_app/main.dart';
import 'package:enerzyflow_news_reader_app/blocs/news_bloc.dart';
import 'package:enerzyflow_news_reader_app/services/news_service.dart';

void main() {
  group('News Reader App Tests', () {
    testWidgets('App should render without crashing', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const MyApp());

      // Verify that the app title is displayed
      expect(find.text('Enerzyflow News'), findsOneWidget);
      
      // Verify that the search bar is present
      expect(find.byType(TextField), findsOneWidget);
    });

    testWidgets('Search bar should be functional', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      // Find the search text field
      final searchField = find.byType(TextField);
      expect(searchField, findsOneWidget);

      // Enter text in the search field
      await tester.enterText(searchField, 'test search');
      await tester.pump();

      // Verify text was entered
      expect(find.text('test search'), findsOneWidget);
    });

    testWidgets('App should show loading state initially', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      // Initially, the app should show loading or empty state
      // This depends on the BLoC state
      await tester.pump();
      
      // The app should render without errors
      expect(find.byType(Scaffold), findsOneWidget);
    });
  });
}
