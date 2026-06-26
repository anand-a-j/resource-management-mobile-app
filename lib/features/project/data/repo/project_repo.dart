import 'dart:developer';

import '../../../../core/api/api.dart';
import '../../../../core/service/local_json_service.dart';
import '../../model/project.dart';

class ProjectRepo {
  Future<DataResponse<List<Project>>> fetchProjects() async {
    try {
      final response = await LocalJsonService.loadJson(
        'assets/mock/projects.json',
      );

      log("projectS : ${response.toString()}");

      final projects = (response as List)
          .map((e) => Project.fromJson(e))
          .toList();

      return DataResponse<List<Project>>(data: projects);
    } catch (e) {
      return DataResponse(error: "Failed to load projects");
    }
  }
}
