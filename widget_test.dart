import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rri_profile/pages/login_page.dart';

void main() {
  testWidgets('Halaman login menampilkan form dan tombol', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    expect(find.text('Masuk'), findsOneWidget);
    expect(find.text('Masuk sebagai Tamu'), findsOneWidget);
    expect(find.text('Daftar'), findsOneWidget);

    // Kolom kosong -> muncul pesan validasi.
    await tester.tap(find.text('Masuk'));
    await tester.pump();
    expect(find.text('Email tidak boleh kosong'), findsOneWidget);
  });
}
