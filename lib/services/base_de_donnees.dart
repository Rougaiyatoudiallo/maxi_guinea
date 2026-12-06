import 'package:hive_ce_flutter/hive_flutter.dart';

late Box boite;

Future<void> ouvrirBase() async {
  await Hive.initFlutter();
  boite = await Hive.openBox('maxi_guinea');
}