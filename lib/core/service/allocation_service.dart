import '../../features/resources/model/resource.dart';

class AllocationService {
  Resource assignResource(Resource resource, int projectId) {
    return Resource(
      id: resource.id,
      name: resource.name,
      role: resource.role,
      skills: resource.skills,
      availability: false,
      projectId: projectId,
    );
  }
}
