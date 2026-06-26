import 'dart:developer';

import '../../../core/api/api.dart';
import '../../../core/service/local_json_service.dart';
import '../model/resource.dart';

class ResourceRepo {
  Future<DataResponse<List<Resource>>> fetchResources() async {
    try {
      final response = await LocalJsonService.loadJson(
        'assets/mock/resources.json',
      );

      final resources = (response as List)
          .map((e) => Resource.fromJson(e))
          .toList();

      return DataResponse<List<Resource>>(data: resources);
    } catch (e) {
      log("errror : ${e.toString()}");
      return DataResponse(error: "FAILED_TO_LOAD");
    }
  }
}
