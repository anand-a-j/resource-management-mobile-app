part of 'project_bloc.dart';

abstract class ProjectState {}

class ProjectInitial extends ProjectState {}

class ProjectLoading extends ProjectState {}

class ProjectSuccess extends ProjectState {
  final List<Project> projects;
  final Project? selectedProject;

  ProjectSuccess({required this.projects, this.selectedProject});

  ProjectSuccess copyWith({List<Project>? projects, Project? selectedProject}) {
    return ProjectSuccess(
      projects: projects ?? this.projects,
      selectedProject: selectedProject ?? this.selectedProject,
    );
  }
}

class ProjectFailed extends ProjectState {
  final String message;

  ProjectFailed(this.message);
}
