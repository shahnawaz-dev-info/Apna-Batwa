import 'package:flutter_test/flutter_test.dart';
import 'package:apnabatwa/core/services/sms_parser_service.dart';

void main() {
  group('SmsParserService Tests', () {
    test('parses JazzCash outgoing food expense SMS', () {
      final parsed = SmsParserService.parse(
        'JazzCash: Rs. 1,250 paid to Foodpanda Chai from your account.',
      );
      expect(parsed, isNotNull);
      expect(parsed!.amountCents, equals(125000));
      expect(parsed.isIncome, isFalse);
      expect(parsed.paymentMethod, equals('JazzCash'));
      expect(parsed.categoryOrSourceGuess, equals('Food'));
    });

    test('parses EasyPaisa incoming pocket money SMS', () {
      final parsed = SmsParserService.parse(
        'Easypaisa: You received Rs. 15,000 from Abu Pocket Money. Ref 84920.',
      );
      expect(parsed, isNotNull);
      expect(parsed!.amountCents, equals(1500000));
      expect(parsed.isIncome, isTrue);
      expect(parsed.paymentMethod, equals('Easypaisa'));
    });

    test('parses SadaPay card transport SMS', () {
      final parsed = SmsParserService.parse(
        'SadaPay: PKR 450.00 spent at InDrive Transport via debit card.',
      );
      expect(parsed, isNotNull);
      expect(parsed!.amountCents, equals(45000));
      expect(parsed.isIncome, isFalse);
      expect(parsed.paymentMethod, equals('Card'));
      expect(parsed.categoryOrSourceGuess, equals('Transport'));
    });

    test('returns null on irrelevant non-financial text', () {
      expect(SmsParserService.parse('Assalam o Alaikum bhai class kab hai?'), isNull);
      expect(SmsParserService.parse('   '), isNull);
    });
  });
}
