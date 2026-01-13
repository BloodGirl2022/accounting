// lib/db/tables/records.dart
import 'package:drift/drift.dart';

class Records extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get itemName =>
      text().withDefault(const Constant(''))();

  RealColumn get price =>
      real()();

  TextColumn get description =>
      text().nullable()();

  // 用一个 DateTime，代替 date + time
  DateTimeColumn get occurredAt =>
      dateTime()();

  // 数值型“枚举 / 外键预留”
  IntColumn get platform =>
      integer().nullable()();

  IntColumn get card =>
      integer()();

  IntColumn get tagMajor =>
      integer().nullable()();

  IntColumn get tagSub =>
      integer().nullable()();
}
