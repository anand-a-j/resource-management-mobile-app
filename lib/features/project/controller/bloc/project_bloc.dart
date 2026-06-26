import 'package:bloc/bloc.dart';

import '../../data/repo/project_repo.dart';
import '../../model/project.dart';

part 'project_event.dart';
part 'project_state.dart';

class ProjectBloc extends Bloc<ProjectEvent, ProjectState> {
  ProjectBloc({required ProjectRepo projectRepo})
    : _projectRepo = projectRepo,
      super(ProjectInitial()) {
    on<FetchProjects>(_onFetchProjects);
    on<SelectProject>(_onSelectProject);
  }

  final ProjectRepo _projectRepo;

  List<Project> _projects = [];

  Future<void> _onFetchProjects(
    FetchProjects event,
    Emitter<ProjectState> emit,
  ) async {
    emit(ProjectLoading());

    final response = await _projectRepo.fetchProjects();

    if (response.hasData) {
      _projects = response.data!;

      emit(ProjectSuccess(projects: _projects));
    } else {
      emit(ProjectFailed(response.error ?? "Something went wrong"));
    }
  }

  void _onSelectProject(SelectProject event, Emitter<ProjectState> emit) {
    emit(ProjectSuccess(projects: _projects, selectedProject: event.project));
  }
}
