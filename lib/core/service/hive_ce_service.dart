import 'package:hive_ce/hive.dart';
import 'package:path_provider/path_provider.dart';

import '../enum/box_types.dart';

class HiveService {
  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);

    await Hive.openBox<dynamic>(BoxType.settings.name);
  }
}
