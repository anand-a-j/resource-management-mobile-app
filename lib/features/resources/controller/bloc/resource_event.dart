part of 'resource_bloc.dart';

abstract class ResourceEvent {}

class FetchResources extends ResourceEvent {}

class FilterResources extends ResourceEvent {
  final String query;

  FilterResources(this.query);
}

class UpdateResource extends ResourceEvent {
  final Resource resource;

  UpdateResource(this.resource);
}

class AllocateResource extends ResourceEvent {
  final Resource resource;
  final Project project;

  AllocateResource({required this.resource, required this.project});
}
