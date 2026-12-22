String formatUsd(double amount, {bool signed = false}) {
  final absolute = amount.abs();
  final parts = absolute.toStringAsFixed(2).split('.');
  final grouped = _groupThousands(int.parse(parts[0]));
  final value = '\$$grouped.${parts[1]}';

  if (!signed) {
    return amount < 0 ? '-$value' : value;
  }
  if (amount > 0) {
    return '+$value';
  }
  if (amount < 0) {
    return '-$value';
  }
  return value;
}

String _groupThousands(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    final remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write(',');
    }
  }
  return buffer.toString();
}
