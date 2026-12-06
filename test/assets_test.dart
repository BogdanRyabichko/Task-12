import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('regions asset contains valid typed data', () async {
    final text = await rootBundle.loadString('assets/data/regions.json');
    final decoded = jsonDecode(text) as List<dynamic>;

    expect(decoded, isNotEmpty);
    for (final item in decoded) {
      final region = item as Map<String, dynamic>;
      expect(region['name'], isA<String>());
      expect(region['cities'], isA<List<dynamic>>());
    }
  });

  test('text, SVG, Lottie and binary assets are bundled', () async {
    expect(
      await rootBundle.loadString('assets/docs/privacy.txt'),
      contains('УЧЕБНЫЙ ПРИМЕР'),
    );
    expect(
      await rootBundle.loadString('assets/icons/app_logo.svg'),
      contains('<svg'),
    );
    expect(
      await rootBundle.loadString('assets/animations/loading.json'),
      contains('"layers"'),
    );

    final binary = await rootBundle.load('assets/data/sample.bin');
    expect(binary.lengthInBytes, greaterThan(0));
  });
}
