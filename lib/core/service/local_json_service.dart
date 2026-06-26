import 'dart:convert';
import 'package:flutter/services.dart';

class LocalJsonService {
  static Future<dynamic> loadJson(String path) async {
    final data = await rootBundle.loadString(path);
    return json.decode(data);
  }
}
