import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter_form/main.dart';

Future<void> _pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1000, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(const FlutterFormApp());
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Form registrasi menampilkan field yang benar', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);

    expect(find.text('Buat Akun'), findsOneWidget);
    expect(find.text('Nama Lengkap'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Kata Sandi'), findsOneWidget);
    expect(find.text('Konfirmasi Kata Sandi'), findsOneWidget);
    expect(find.text('Daftar Sekarang'), findsOneWidget);
  });

  testWidgets('Validasi form menolak data kosong', (WidgetTester tester) async {
    await _pumpApp(tester);

    await tester.tap(find.text('Daftar Sekarang'));
    await tester.pumpAndSettle();

    expect(find.text('Nama wajib diisi'), findsOneWidget);
    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Kata sandi wajib diisi'), findsOneWidget);
    expect(find.text('Konfirmasi sandi wajib diisi'), findsOneWidget);
  });

  testWidgets('Menolak submit jika syarat belum dicentang', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);

    await tester.enterText(find.byType(TextFormField).at(0), 'Budi Santoso');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'budi@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), 'sandi1234');
    await tester.enterText(find.byType(TextFormField).at(3), 'sandi1234');

    await tester.tap(find.text('Daftar Sekarang'));
    await tester.pumpAndSettle();

    expect(find.text('Centang persyaratan terlebih dahulu'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('Submit berhasil menampilkan halaman hasil', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);

    await tester.enterText(find.byType(TextFormField).at(0), 'Budi Santoso');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'budi@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), 'sandi1234');
    await tester.enterText(find.byType(TextFormField).at(3), 'sandi1234');

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Daftar Sekarang'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.text('Pendaftaran Berhasil'), findsOneWidget);
    expect(find.text('Budi Santoso'), findsOneWidget);
    expect(find.text('budi@example.com'), findsOneWidget);
    expect(find.text('••••••••'), findsOneWidget);

    await tester.tap(find.text('Daftar Lagi'));
    await tester.pumpAndSettle();

    expect(find.text('Buat Akun'), findsOneWidget);
    expect(find.text('Pendaftaran Berhasil'), findsNothing);
    expect(find.text('Budi Santoso'), findsNothing);
  });
}
