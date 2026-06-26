import 'package:flutter/material.dart';

import '../../../../core/extension/common.dart';
import '../../model/project.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.selected,
    this.onTap,
  });

  final Project project;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selected
              ? context.primary.withOpacity(.08)
              : context.primaryContainer.withOpacity(.05),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? context.primary
                : context.primary.withOpacity(.15),
            width: selected ? 2 : 1,
          ),
        ),

        child: Row(
          children: [
            Container(
              height: 52,
              width: 52,
              decoration: BoxDecoration(
                color: context.primary.withOpacity(.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(Icons.folder_copy_outlined, color: context.primary),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.name,
                    style: context.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    project.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.bodyMedium?.copyWith(
                      color: context.onSurface.withOpacity(.65),
                    ),
                  ),
                ],
              ),
            ),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: selected
                  ? Icon(
                      Icons.check_circle,
                      key: const ValueKey(1),
                      color: context.primary,
                    )
                  : Icon(
                      Icons.chevron_right,
                      key: const ValueKey(2),
                      color: context.onSurface.withOpacity(.5),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
