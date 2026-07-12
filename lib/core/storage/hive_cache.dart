import 'package:hive_flutter/hive_flutter.dart';

class HiveCache {
  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Open necessary boxes
    await Hive.openBox('learner_box');
  }

  Future<void> clearAllBoxes() async {
    // Clear data without closing the box, closing it adds reopen cost
    if (Hive.isBoxOpen('learner_box')) {
      await Hive.box('learner_box').clear();
    }
  }
}
