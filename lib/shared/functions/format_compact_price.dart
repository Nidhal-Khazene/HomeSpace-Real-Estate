String formatCompactPrice(num price) {
  final value = price.toDouble();
  if (value >= 1000000) {
    final millions = value / 1000000;
    final formatted = millions % 1 == 0
        ? millions.toInt().toString()
        : millions.toStringAsFixed(1);
    return '\$${formatted}M';
  }
  if (value >= 1000) {
    final thousands = value / 1000;
    final formatted = thousands % 1 == 0
        ? thousands.toInt().toString()
        : thousands.toStringAsFixed(1);
    return '\$${formatted}k';
  }
  return '\$${price.round()}';
}
