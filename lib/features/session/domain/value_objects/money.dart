/// Money Value Object
/// 
/// Represents a monetary amount with currency
/// Immutable value object following DDD principles

class Money {
  final double amount;
  final Currency currency;

  const Money({
    required this.amount,
    this.currency = Currency.usd,
  }) : assert(amount >= 0, 'Amount cannot be negative');

  String format() {
    return '${currency.symbol}${amount.toStringAsFixed(2)}';
  }

  Money operator +(Money other) {
    if (currency != other.currency) {
      throw ArgumentError('Cannot add money with different currencies');
    }
    return Money(amount: amount + other.amount, currency: currency);
  }

  Money operator -(Money other) {
    if (currency != other.currency) {
      throw ArgumentError('Cannot subtract money with different currencies');
    }
    return Money(amount: amount - other.amount, currency: currency);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Money &&
          runtimeType == other.runtimeType &&
          amount == other.amount &&
          currency == other.currency;

  @override
  int get hashCode => amount.hashCode ^ currency.hashCode;

  @override
  String toString() => format();
}

enum Currency {
  usd('\$'),
  eur('€'),
  gbp('£'),
  jpy('¥');

  final String symbol;
  const Currency(this.symbol);
}

