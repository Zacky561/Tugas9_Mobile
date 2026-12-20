import 'package:flutter_test/flutter_test.dart';
import 'package:tugas9_mobile/utils/validators.dart';

void main() {
  group('Validators.nama', () {
    test('rejects empty and too-short names', () {
      expect(Validators.nama('  '), isNotNull);
      expect(Validators.nama('AB'), 'Nama minimal 3 karakter');
    });

    test('accepts a trimmed name with at least three characters', () {
      expect(Validators.nama('  Ana  '), isNull);
    });
  });

  group('Validators.email', () {
    test('rejects malformed email addresses', () {
      expect(Validators.email(''), 'Email tidak boleh kosong');
      expect(Validators.email('invalid-email'), 'Format email tidak valid');
    });

    test('accepts a valid email address', () {
      expect(Validators.email('ana@example.com'), isNull);
    });
  });

  group('Validators.passwordRegister', () {
    test('requires a strong password', () {
      expect(
        Validators.passwordRegister('short'),
        'Password minimal 8 karakter',
      );
      expect(
        Validators.passwordRegister('password1'),
        'Password harus mengandung huruf besar',
      );
    });

    test('accepts a password meeting all requirements', () {
      expect(Validators.passwordRegister('Password1'), isNull);
    });
  });

  test('konfirmasiPassword rejects a mismatch', () {
    expect(
      Validators.konfirmasiPassword('Different1', 'Password1'),
      'Konfirmasi password tidak sama',
    );
  });
}
