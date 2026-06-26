import 'package:bloc/bloc.dart';

import '../../../../core/service/allocation_service.dart';
import '../../../project/model/project.dart';
import '../../data/resources_repo.dart';
import '../../model/resource.dart';

part 'resource_event.dart';
part 'resource_state.dart';

class ResourceBloc extends Bloc<ResourceEvent, ResourceState> {
  final ResourceRepo _repo;
  final AllocationService _allocationService;

  List<Resource> _allResources = [];

  ResourceBloc({
    required ResourceRepo repo,
    required AllocationService allocationService,
  }) : _repo = repo,
       _allocationService = allocationService,
       super(ResourceInitial()) {
    on<FetchResources>(_onFetchResources);
    on<FilterResources>(_onFilterResources);
    on<UpdateResource>(_onUpdateResource);
    on<AllocateResource>(_onAllocateResource);
  }

  Future<void> _onFetchResources(
    FetchResources event,
    Emitter<ResourceState> emit,
  ) async {
    emit(ResourceLoading());

    final response = await _repo.fetchResources();

    if (response.hasData) {
      _allResources = response.data!;
      emit(ResourceSuccess(resources: _allResources));
    } else {
      emit(ResourceFailed(message: response.error ?? "Error"));
    }
  }

  void _onFilterResources(FilterResources event, Emitter<ResourceState> emit) {
    final filtered = _allResources.where((r) {
      return r.name.toLowerCase().contains(event.query.toLowerCase()) ||
          r.role.toLowerCase().contains(event.query.toLowerCase()) ||
          r.skills.any(
            (s) => s.toLowerCase().contains(event.query.toLowerCase()),
          );
    }).toList();

    emit(ResourceSuccess(resources: filtered));
  }

  void _onUpdateResource(UpdateResource event, Emitter<ResourceState> emit) {
    _allResources = _allResources.map((r) {
      if (r.id == event.resource.id) {
        return event.resource;
      }
      return r;
    }).toList();

    emit(ResourceSuccess(resources: _allResources));
  }

  void _onAllocateResource(
    AllocateResource event,
    Emitter<ResourceState> emit,
  ) {
    final allocated = _allocationService.assignResource(
      event.resource,
      event.project.id,
    );

    _allResources = _allResources.map((r) {
      if (r.id == allocated.id) {
        return allocated;
      }
      return r;
    }).toList();

    emit(ResourceSuccess(resources: _allResources));
  }
}
