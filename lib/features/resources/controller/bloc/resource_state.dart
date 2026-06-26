part of 'resource_bloc.dart';

abstract class ResourceState {}

class ResourceInitial extends ResourceState {}

class ResourceLoading extends ResourceState {}

class ResourceSuccess extends ResourceState {
  final List<Resource> resources;

  ResourceSuccess({required this.resources});
}

class ResourceFailed extends ResourceState {
  final String message;

  ResourceFailed({required this.message});
}
