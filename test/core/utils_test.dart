import 'package:flutter_cloud_lab/core/utils/currency_formatter.dart';
import 'package:flutter_cloud_lab/core/utils/date_formatter.dart';
import 'package:flutter_cloud_lab/core/utils/greeting.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatUsd', () {
    test('formats whole and fractional amounts', () {
      expect(formatUsd(2400), r'$2,400.00');
      expect(formatUsd(12.99), r'$12.99');
      expect(formatUsd(-17.4), r'-$17.40');
    });

    test('adds signs when requested', () {
      expect(formatUsd(320, signed: true), r'+$320.00');
      expect(formatUsd(-48, signed: true), r'-$48.00');
    });
  });

  group('greetingFor', () {
    test('returns a time-of-day greeting', () {
      expect(greetingFor(DateTime(2026, 12, 22, 8)), 'Good morning');
      expect(greetingFor(DateTime(2026, 12, 22, 14)), 'Good afternoon');
      expect(greetingFor(DateTime(2026, 12, 22, 21)), 'Good evening');
    });
  });

  group('date formatters', () {
    test('formats compact dates', () {
      final date = DateTime(2026, 12, 22);
      expect(formatShortDate(date), 'Dec 22');
      expect(formatWeekdayDate(date), 'Tue, Dec 22');
    });
  });
}
