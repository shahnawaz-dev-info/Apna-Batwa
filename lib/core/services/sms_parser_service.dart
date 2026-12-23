class ParsedSmsTransaction {
  final int amountCents;
  final bool isIncome;
  final String paymentMethod;
  final String categoryOrSourceGuess;
  final String? counterparty;
  final String rawText;

  const ParsedSmsTransaction({
    required this.amountCents,
    required this.isIncome,
    required this.paymentMethod,
    required this.categoryOrSourceGuess,
    this.counterparty,
    required this.rawText,
  });
}

class SmsParserService {
  static ParsedSmsTransaction? parse(String rawText) {
    final trimmed = rawText.trim();
    if (trimmed.isEmpty) return null;

    // 1. Extract amount (supports "Rs. 1,250.50", "PKR 5000", "Rs 850", "PKR 2,400")
    final amountRegex = RegExp(
      r'(?:Rs\.?|PKR)\s*([0-9][0-9,]*(?:\.[0-9]{1,2})?)',
      caseSensitive: false,
    );
    Match? match = amountRegex.firstMatch(trimmed);

    // Fallback: look for amount after words like "of" or "amount"
    match ??= RegExp(
      r'(?:amount|sum|paid|received|sent)\s+(?:of\s+)?([0-9][0-9,]*(?:\.[0-9]{1,2})?)',
      caseSensitive: false,
    ).firstMatch(trimmed);

    if (match == null) return null;

    final rawNum = match.group(1)!.replaceAll(',', '');
    final parsedDouble = double.tryParse(rawNum);
    if (parsedDouble == null || parsedDouble <= 0) return null;
    final amountCents = (parsedDouble * 100).round();

    final lower = trimmed.toLowerCase();

    // 2. Detect Income vs Expense
    const incomeKeywords = [
      'received',
      'credited',
      'deposited',
      'cashback',
      'refund',
      'salary',
      'came into',
      'transfer from',
      'money in',
    ];
    const expenseKeywords = [
      'sent',
      'paid',
      'debited',
      'spent',
      'withdrawn',
      'purchase',
      'bought',
      'transferred to',
      'bill payment',
      'deducted',
      'charged',
    ];

    int incomeScore = 0;
    int expenseScore = 0;
    for (final k in incomeKeywords) {
      if (lower.contains(k)) incomeScore++;
    }
    for (final k in expenseKeywords) {
      if (lower.contains(k)) expenseScore++;
    }
    final isIncome = incomeScore > expenseScore;

    // 3. Detect Pakistani Payment Method / Wallet
    String paymentMethod = 'Bank Transfer';
    if (lower.contains('jazzcash') || lower.contains('jazz cash')) {
      paymentMethod = 'JazzCash';
    } else if (lower.contains('easypaisa') || lower.contains('easy paisa')) {
      paymentMethod = 'Easypaisa';
    } else if (lower.contains('sadapay') || lower.contains('nayapay') || lower.contains('visa') || lower.contains('mastercard') || lower.contains('card')) {
      paymentMethod = 'Card';
    } else if (lower.contains('cash') || lower.contains('atm')) {
      paymentMethod = 'Cash';
    }

    // 4. Guess counterparty (to/from/at ...)
    String? counterparty;
    final cpMatch = RegExp(
      r'(?:to|from|at)\s+([A-Za-z0-9][A-Za-z0-9\s&\.-]{2,28})(?:\s+on|\s+via|\s+ref|\.|,|$)',
      caseSensitive: false,
    ).firstMatch(trimmed);
    if (cpMatch != null) {
      final candidate = cpMatch.group(1)!.trim();
      if (candidate.isNotEmpty &&
          !candidate.toLowerCase().startsWith('your ') &&
          !candidate.toLowerCase().startsWith('account')) {
        counterparty = candidate;
      }
    }

    // 5. Category / Source Guess
    String categoryGuess;
    if (isIncome) {
      if (lower.contains('freelanc') || lower.contains('payoneer') || lower.contains('upwork') || lower.contains('fiverr')) {
        categoryGuess = 'Freelancing';
      } else if (lower.contains('salary')) {
        categoryGuess = 'Salary';
      } else if (lower.contains('scholar')) {
        categoryGuess = 'Scholarship';
      } else {
        categoryGuess = 'Pocket Money';
      }
    } else {
      if (lower.contains('food') || lower.contains('panda') || lower.contains('cafe') || lower.contains('kfc') || lower.contains('restaurant') || lower.contains('chai')) {
        categoryGuess = 'Food';
      } else if (lower.contains('indrive') || lower.contains('careem') || lower.contains('uber') || lower.contains('yango') || lower.contains('daewoo') || lower.contains('fuel')) {
        categoryGuess = 'Transport';
      } else if (lower.contains('jazz') || lower.contains('zong') || lower.contains('ufone') || lower.contains('telenor') || lower.contains('nayatel') || lower.contains('bundle') || lower.contains('package')) {
        categoryGuess = 'Mobile/Internet';
      } else if (lower.contains('uni') || lower.contains('fee') || lower.contains('book') || lower.contains('photocopy')) {
        categoryGuess = 'Education';
      } else if (lower.contains('hostel') || lower.contains('mess') || lower.contains('rent')) {
        categoryGuess = 'Hostel/Rent';
      } else if (lower.contains('netflix') || lower.contains('spotify') || lower.contains('canva') || lower.contains('google')) {
        categoryGuess = 'Software/Subscriptions';
      } else {
        categoryGuess = 'Other';
      }
    }

    return ParsedSmsTransaction(
      amountCents: amountCents,
      isIncome: isIncome,
      paymentMethod: paymentMethod,
      categoryOrSourceGuess: categoryGuess,
      counterparty: counterparty,
      rawText: trimmed,
    );
  }
}
