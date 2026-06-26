part of 'project_bloc.dart';

abstract class ProjectEvent {}

class FetchProjects extends ProjectEvent {}

class SelectProject extends ProjectEvent {
  final Project project;

  SelectProject(this.project);
}
