String formatSalam(String nama) {
  if (nama.isEmpty) {
    throw ArgumentError('Nama tidak boleh kosong.');
  }
  return 'Halo, $nama';
}
