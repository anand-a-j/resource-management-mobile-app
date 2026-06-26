import 'package:ewire_store/features/project/model/project.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/components/custom_searchfield.dart';
import '../../../core/components/error_state_view.dart';
import '../../../core/extension/common.dart';
import '../../resources/controller/bloc/resource_bloc.dart';
import '../../resources/view/widgets/resources_card.dart';

class ProjectDetailsScreen extends StatefulWidget {
  const ProjectDetailsScreen({super.key, required this.project});

  final Project project;

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    context.read<ResourceBloc>().add(FetchResources());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.project.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _projectInfo(),

            const SizedBox(height: 20),

            CustomSearchField(
              controller: _searchController,
              hintText: "Search Resource",
              onChanged: (value) {
                context.read<ResourceBloc>().add(FilterResources(value));
              },
            ),

            const SizedBox(height: 20),

            Expanded(
              child: BlocBuilder<ResourceBloc, ResourceState>(
                builder: (context, state) {
                  if (state is ResourceLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is ResourceFailed) {
                    return ErrorStateView(
                      title: state.message,
                      onTap: () {
                        context.read<ResourceBloc>().add(FetchResources());
                      },
                    );
                  }

                  if (state is ResourceSuccess) {
                    final assigned = state.resources
                        .where((e) => e.projectId == widget.project.id)
                        .toList();

                    final available = state.resources
                        .where((e) => e.availability)
                        .toList();

                    return ListView(
                      children: [
                        Text("Assigned Resources", style: context.titleMedium),

                        const SizedBox(height: 12),

                        ...assigned.map(
                          (resource) =>
                              ResourceCard(resource: resource, onTap: () {}),
                        ),

                        const SizedBox(height: 24),

                        Text("Available Resources", style: context.titleMedium),

                        const SizedBox(height: 12),

                        ...available.map(
                          (resource) => ResourceCard(
                            resource: resource,
                            onTap: () {
                              context.read<ResourceBloc>().add(
                                AllocateResource(
                                  resource: resource,
                                  project: widget.project,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _projectInfo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.project.name, style: context.titleLarge),

            const SizedBox(height: 8),

            Text(widget.project.description),
          ],
        ),
      ),
    );
  }
}
