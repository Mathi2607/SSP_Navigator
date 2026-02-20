import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/section.dart';

class SectionRouteLoader {
  static Future<List<SectionRoute>> loadRoutes() async {
    final jsonStr =
        await rootBundle.loadString('assets/routes/master_routes.json');

    final List<dynamic> data = json.decode(jsonStr);
    return data.map<SectionRoute>((e) => SectionRoute.fromJson(e)).toList();
  }
}
