import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2/helper.dart';

void main() {
  group('formatSalam Unit Test', () {
    test('Mengembalikan teks sapaan untuk input nama normal', () {
      expect(formatSalam('Mahasiswa'), equals('Halo, Mahasiswa'));
    });

    test('Melempar ArgumentError ketika input nama kosong', () {
      expect(() => formatSalam(''), throwsArgumentError);
    });
  });
}
