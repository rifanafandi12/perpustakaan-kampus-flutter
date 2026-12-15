import 'package:flutter_test/flutter_test.dart';
import 'package:perpustakaan_kampus/utils/text_sanitizer.dart';

void main() {
  test('penyaring input menghapus emoji dan menjaga teks biasa', () {
    final symbol = String.fromCharCode(0x1F44B);
    final result = const EmojiStripTextInputFormatter().formatEditUpdate(
      const TextEditingValue(text: ''),
      TextEditingValue(text: 'Nama $symbol mahasiswa'),
    );

    expect(result.text, 'Nama mahasiswa');
  });
}
