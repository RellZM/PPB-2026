import 'package:flutter_test/flutter_test.dart';
import 'package:money_tracker/main.dart';
import 'package:money_tracker/pages/home_page.dart';

void main() {
  test('formatRupiah', () {
    expect(formatRupiah(0), 'Rp 0');
    expect(formatRupiah(500), 'Rp 500');
    expect(formatRupiah(50000), 'Rp 50.000');
    expect(formatRupiah(1800000), 'Rp 1.800.000');
  });

  testWidgets('Dashboard tampil', (tester) async {
    await tester.pumpWidget(const MoneyTrackerApp());
    expect(find.text('Money Tracker'), findsOneWidget);
    expect(find.text('Rp 1.800.000'), findsOneWidget);
    expect(find.text('Rp 2.500.000'), findsOneWidget);
    expect(find.text('Rp 700.000'), findsOneWidget);
    expect(find.text('Belanja Bulanan'), findsOneWidget);
    expect(find.text('+ Rp 500.000'), findsOneWidget);
  });
}
