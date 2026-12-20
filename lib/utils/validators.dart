class Validators {
  static String? nama(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Nama tidak boleh kosong';
    if (value.length < 3) return 'Nama minimal 3 karakter';
    return null;
  }

  static String? email(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Email tidak boleh kosong';
    final regex = RegExp(r'^[\w\.\-+]+@([\w\-]+\.)+[a-zA-Z]{2,}$');
    if (!regex.hasMatch(value)) return 'Format email tidak valid';
    return null;
  }

  static String? password(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Password tidak boleh kosong';
    if (value.length < 6) return 'Password minimal 6 karakter';
    return null;
  }

  /// Validasi password yang lebih ketat untuk register.
  static String? passwordRegister(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Password tidak boleh kosong';
    if (value.length < 8) return 'Password minimal 8 karakter';
    if (value.contains(' ')) return 'Password tidak boleh mengandung spasi';
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password harus mengandung huruf besar';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Password harus mengandung huruf kecil';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password harus mengandung angka';
    }
    return null;
  }

  static String? konfirmasiPassword(String? v, String password) {
    if (v == null || v.isEmpty) return 'Konfirmasi password tidak boleh kosong';
    if (v != password) return 'Konfirmasi password tidak sama';
    return null;
  }
}
