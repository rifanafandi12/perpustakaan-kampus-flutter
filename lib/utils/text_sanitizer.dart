import 'package:flutter/services.dart';

String sanitizePlainText(String input) {
  final output = StringBuffer();
  for (final codePoint in input.runes) {
    if (!_isEmojiCodePoint(codePoint)) output.writeCharCode(codePoint);
  }
  return output.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}

bool _isEmojiCodePoint(int value) {
  return value == 0x200D ||
      value == 0x20E3 ||
      value == 0xFE0F ||
      (value >= 0xFE00 && value <= 0xFE0E) ||
      (value >= 0x1F000 && value <= 0x1FAFF) ||
      (value >= 0x1F1E6 && value <= 0x1F1FF) ||
      (value >= 0x1F3FB && value <= 0x1F3FF) ||
      (value >= 0xE0020 && value <= 0xE007F) ||
      (value >= 0x2600 && value <= 0x27BF) ||
      (value >= 0x2300 && value <= 0x23FF);
}

class EmojiStripTextInputFormatter extends TextInputFormatter {
  const EmojiStripTextInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final sanitized = sanitizePlainText(newValue.text);
    return newValue.copyWith(
      text: sanitized,
      selection: TextSelection.collapsed(offset: sanitized.length),
      composing: TextRange.empty,
    );
  }
}
