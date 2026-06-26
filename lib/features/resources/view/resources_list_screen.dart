import 'package:ewire_store/core/components/empty_state_view.dart';
import 'package:ewire_store/core/components/error_state_view.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/components/custom_filter_button.dart';
import '../../../core/components/custom_searchfield.dart';
import '../../../core/extension/common.dart';
import '../controller/bloc/resource_bloc.dart';
import 'widgets/resources_card.dart';

class ResourceScreen extends StatefulWidget {
  const ResourceScreen({super.key});

  @override
  State<ResourceScreen> createState() => _ResourceScreenState();
}

class _ResourceScreenState extends State<ResourceScreen> {
  final TextEditingController _searchController = TextEditingController();

  final ValueNotifier<String> _searchNotifier = ValueNotifier("");

  @override
  void initState() {
    super.initState();

    context.read<ResourceBloc>().add(FetchResources());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Resources", style: context.titleLarge),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomSearchField(
                    controller: _searchController,
                    hintText: "Search Resource",
                    onChanged: (value) {
                      _searchNotifier.value = value;

                      context.read<ResourceBloc>().add(FilterResources(value));
                    },
                  ),
                ),

                const SizedBox(width: 12),

                CustomFilterButton(onPressed: () {}),
              ],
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
                    if (state.resources.isEmpty) {
                      return const EmptyStateView(title: "No Resources");
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        context.read<ResourceBloc>().add(FetchResources());
                      },
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: state.resources.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 16),
                        itemBuilder: (_, index) {
                          final resource = state.resources[index];

                          return ResourceCard(resource: resource, onTap: () {});
                        },
                      ),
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
}
