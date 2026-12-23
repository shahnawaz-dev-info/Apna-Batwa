import 'package:flutter_test/flutter_test.dart';
import 'package:apnabatwa/features/dashboard/presentation/providers/dashboard_providers.dart';

void main() {
  group('Balance Calculation Logic', () {
    test('Calculates balance with Khata and Savings enabled', () {
      final balance = calculateNetBalanceCents(
        totalIncomeCents: 500000, // 5000
        totalExpensesCents: 150000, // 1500
        totalYouOweCents: 50000, // +500
        totalOthersOweYouCents: 20000, // -200
        totalActiveSavingsCents: 100000, // -1000
        includeKhata: true,
        includeSavings: true,
      );

      expect(balance, equals(280000)); // 5000 - 1500 + 500 - 200 - 1000 = 2800
    });

    test('Excludes Khata when enableKhata is false', () {
      final balance = calculateNetBalanceCents(
        totalIncomeCents: 500000,
        totalExpensesCents: 150000,
        totalYouOweCents: 50000,
        totalOthersOweYouCents: 20000,
        totalActiveSavingsCents: 100000,
        includeKhata: false,
        includeSavings: true,
      );

      expect(balance, equals(250000)); // 5000 - 1500 - 1000 = 2500
    });

    test('Excludes Savings when enableSavings is false', () {
      final balance = calculateNetBalanceCents(
        totalIncomeCents: 500000,
        totalExpensesCents: 150000,
        totalYouOweCents: 50000,
        totalOthersOweYouCents: 20000,
        totalActiveSavingsCents: 100000,
        includeKhata: true,
        includeSavings: false,
      );

      expect(balance, equals(380000)); // 5000 - 1500 + 500 - 200 = 3800
    });

    test('Calculates pure Income - Expenses when both Khata and Savings are off', () {
      final balance = calculateNetBalanceCents(
        totalIncomeCents: 100000,
        totalExpensesCents: 250000,
        totalYouOweCents: 50000,
        totalOthersOweYouCents: 20000,
        totalActiveSavingsCents: 100000,
        includeKhata: false,
        includeSavings: false,
      );

      expect(balance, equals(-150000));
    });
  });
}
