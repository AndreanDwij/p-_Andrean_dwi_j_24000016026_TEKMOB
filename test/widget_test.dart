import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_4/main.dart';

void main() {

  testWidgets(
    'Testing Home Page',
    (WidgetTester tester) async {

      // Menjalankan aplikasi
      await tester.pumpWidget(MyApp());

      // Mengecek apakah tulisan muncul
      expect(find.text('Home Page'), findsOneWidget);

      // Mengecek tombol
      expect(find.text('Ke Form Page'), findsOneWidget);
      expect(find.text('Ke API Page'), findsOneWidget);

    },
  );

}