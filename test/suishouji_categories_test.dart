import 'package:flutter_test/flutter_test.dart';
import 'package:verifin/app/models.dart';
import 'package:verifin/app/suishouji_categories.dart';
import 'package:verifin/local_storage/local_storage.dart';
import 'support/test_harness.dart';

void main() {
  useTestDatabases();
  testWidgets('select the classic template from category management', (
    tester,
  ) async {
    final c = await pumpApp(tester);
    await tester.pumpAndSettle();
    await tapBottomTab(tester, 3);
    final manage = find.text('分类管理');
    await tester.ensureVisible(manage);
    await tester.tap(manage);
    await tester.pumpAndSettle();
    await tester.tap(find.text('添加随手记收支分类'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('经典账本（'));
    await tester.pumpAndSettle();
    final parent = c.categories.singleWhere((v) => v.label == '食品酒水');
    expect(
      c.categories.where((v) => v.parentId == parent.id && v.label == '早午晚餐'),
      hasLength(1),
    );
    expect(tester.takeException(), isNull);
  });
  test(
    'original names, hierarchy and existing IDs survive repeated imports and restart',
    () async {
      final store = LocalKeyValueStore();
      final c = await makeController(store);
      c.addCategory(type: EntryType.expense, label: '食品酒水', iconCode: 'dining');
      final parent = c.categories.singleWhere((v) => v.label == '食品酒水');
      final book = c.activeBook.id;
      expect(
        c.addSuishoujiCategories(SuishoujiTemplate.classic),
        greaterThan(0),
      );
      final meal = c.categories.singleWhere(
        (v) => v.label == '早午晚餐' && v.parentId == parent.id,
      );
      expect(meal.type, EntryType.expense);
      final income = c.categories.singleWhere(
        (v) => v.label == '职业收入' && v.type == EntryType.income,
      );
      expect(
        c.categories.where((v) => v.label == '工资收入' && v.parentId == income.id),
        hasLength(1),
      );
      expect(c.addSuishoujiCategories(SuishoujiTemplate.classic), 0);
      final before = c.categories.map((v) => v.id).toSet();
      c.addLedgerBook('独立账本');
      expect(c.categories.any((v) => v.id == meal.id), isFalse);
      c.addSuishoujiCategories(SuishoujiTemplate.daily);
      final dining = c.categories.singleWhere(
        (v) =>
            v.type == EntryType.expense &&
            v.parentId == null &&
            v.label == '餐饮',
      );
      expect(
        c.categories.where((v) => v.label == '三餐' && v.parentId == dining.id),
        hasLength(1),
      );
      expect(c.addSuishoujiCategories(SuishoujiTemplate.daily), 0);
      await c.waitForPendingWritesSucceeded();
      final reopened = await makeController(store);
      reopened.switchLedgerBook(book);
      expect(reopened.categories.map((v) => v.id).toSet(), before);
      expect(
        reopened.categories.singleWhere((v) => v.id == meal.id).parentId,
        parent.id,
      );
    },
  );
}
