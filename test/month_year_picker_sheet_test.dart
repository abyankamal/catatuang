import 'package:catatuang/core/widgets/month_year_picker_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('MonthYearPickerSheet renders months, changes year, and invokes onSelected', (tester) async {
    int? selectedYear;
    int? selectedMonth;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => MonthYearPickerSheet.show(
                context,
                initialYear: 2026,
                initialMonth: 3,
                title: 'Pilih Periode Uji',
                onSelected: (year, month) {
                  selectedYear = year;
                  selectedMonth = month;
                },
              ),
              child: const Text('Open Picker'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open Picker'));
    await tester.pumpAndSettle();

    expect(find.text('Pilih Periode Uji'), findsOneWidget);
    expect(find.text('2026'), findsOneWidget);
    expect(find.text('Januari'), findsOneWidget);
    expect(find.text('Desember'), findsOneWidget);

    // Increment year to 2027
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await tester.pump();
    expect(find.text('2027'), findsOneWidget);

    // Tap 'Juli' (month 7)
    await tester.tap(find.text('Juli'));
    await tester.pumpAndSettle();

    expect(selectedYear, 2027);
    expect(selectedMonth, 7);
  });
}
