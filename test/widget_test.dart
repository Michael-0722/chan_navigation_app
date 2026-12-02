import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chan_navigation_app/firebase_options.dart';
import 'package:chan_navigation_app/login_screen.dart';
import 'package:chan_navigation_app/register_screen.dart';
import 'package:chan_navigation_app/calculator_screen.dart';
import 'package:chan_navigation_app/image_upload_page.dart';
import 'package:chan_navigation_app/social_media/social_media.dart';

void main() {
  group('Laboratory Activity 11 - Firebase Auth & Module Tests', () {
    test('Use Case 1: Firebase Options Configuration Check', () {
      final options = DefaultFirebaseOptions.web;
      expect(options.projectId, 'chan-student-app');
      expect(options.appId, startsWith('1:374122341196:web:'));
      expect(options.authDomain, 'chan-student-app.firebaseapp.com');
    });

    testWidgets('Use Case 2: Login Screen Renders Email & Password Fields',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

      expect(find.text('Login'), findsWidgets);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Create an account'), findsOneWidget);

      // Submit empty form -> validation errors appear
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();
      expect(find.text('Enter your email address.'), findsOneWidget);
      expect(find.text('Enter your password.'), findsOneWidget);
    });

    testWidgets('Use Case 3: Register Screen Validates Mismatched Passwords',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'student@example.com');
      await tester.enterText(fields.at(1), 'secret123');
      await tester.enterText(fields.at(2), 'different123');

      await tester.tap(find.widgetWithText(ElevatedButton, 'Register'));
      await tester.pump();

      expect(find.text('Passwords do not match.'), findsOneWidget);
    });

    testWidgets('Use Case 4: Calculator & Social Media Modules Render',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: CalculatorScreen()));
      expect(find.byType(CalculatorScreen), findsOneWidget);

      await tester.pumpWidget(
        const MaterialApp(
          home: SocialMediaPage(username: 'student@example.com'),
        ),
      );
      expect(find.text('Social Media'), findsOneWidget);
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'Caption'),
        'Post by Firebase email user!',
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Submit Post'));
      await tester.pumpAndSettle();
      expect(find.text('Post by Firebase email user!'), findsOneWidget);
    });

    testWidgets('Use Case 5: Image Upload Page Disables Upload Without Image',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: ImageUploadPage()));

      expect(find.text('Cloudinary Image Upload'), findsOneWidget);
      expect(find.text('No image selected'), findsOneWidget);
      expect(find.text('Select Image'), findsOneWidget);

      final uploadActionFinder = find.ancestor(
        of: find.text('Upload Image'),
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      );
      final uploadButton = tester.widget<ButtonStyleButton>(uploadActionFinder);
      expect(uploadButton.onPressed, isNull);
    });
  });
}
