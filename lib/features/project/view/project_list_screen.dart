import 'package:ewire_store/core/components/empty_state_view.dart';
import 'package:ewire_store/core/components/error_state_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extension/common.dart';
import '../controller/bloc/project_bloc.dart';
import 'widgets/project_card.dart';

class ProjectListScreen extends StatefulWidget {
  const ProjectListScreen({super.key});

  @override
  State<ProjectListScreen> createState() => _ProjectListScreenState();
}

class _ProjectListScreenState extends State<ProjectListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProjectBloc>().add(FetchProjects());
  }

  Future<void> _refresh() async {
    context.read<ProjectBloc>().add(FetchProjects());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Projects", style: context.titleLarge)),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<ProjectBloc, ProjectState>(
          builder: (context, state) {
            if (state is ProjectLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ProjectFailed) {
              return ErrorStateView(
                title: state.message,
                onTap: () {
                  context.read<ProjectBloc>().add(FetchProjects());
                },
              );
            }

            if (state is ProjectSuccess) {
              if (state.projects.isEmpty) {
                return const EmptyStateView(title: "No Projects");
              }

              return RefreshIndicator(
                onRefresh: _refresh,
                child: ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: state.projects.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (_, index) {
                    final project = state.projects[index];

                    return ProjectCard(
                      project: project,
                      selected: state.selectedProject?.id == project.id,
                      onTap: () {
                        context.push('/project-details', extra: project);
                      },
                    );
                  },
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
