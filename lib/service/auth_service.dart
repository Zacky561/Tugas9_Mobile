import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Mengembalikan null jika sukses, atau pesan error berbahasa Indonesia.
  Future<String?> register({
    required String nama,
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await cred.user?.updateDisplayName(nama.trim());
      // Firebase otomatis login setelah register, jadi logout dulu
      // supaya user diarahkan ke halaman login (bukan langsung ke home).
      await _auth.signOut();
      return null;
    } on FirebaseAuthException catch (e) {
      return pesanError(e.code);
    } catch (_) {
      return 'Terjadi kesalahan, silakan coba lagi';
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return pesanError(e.code);
    } catch (_) {
      return 'Terjadi kesalahan, silakan coba lagi';
    }
  }

  Future<void> logout() => _auth.signOut();

  static String pesanError(String code) {
    switch (code) {
      case 'invalid-email':
        return 'Format email tidak valid';
      case 'user-disabled':
        return 'Akun ini telah dinonaktifkan';
      case 'user-not-found':
        return 'Akun dengan email tersebut tidak ditemukan';
      case 'wrong-password':
        return 'Password yang dimasukkan salah';
      case 'invalid-credential':
      case 'invalid-login-credentials':
        return 'Email atau password salah';
      case 'email-already-in-use':
        return 'Email sudah terdaftar, silakan gunakan email lain';
      case 'weak-password':
        return 'Password terlalu lemah, gunakan kombinasi yang lebih kuat';
      case 'operation-not-allowed':
        return 'Metode login email/password belum diaktifkan';
      case 'missing-email':
        return 'Email tidak boleh kosong';
      case 'missing-password':
        return 'Password tidak boleh kosong';
      case 'channel-error':
        return 'Email dan password harus diisi';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan, coba lagi beberapa saat lagi';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet, periksa jaringan Anda';
      default:
        return 'Terjadi kesalahan ($code), silakan coba lagi';
    }
  }
}
