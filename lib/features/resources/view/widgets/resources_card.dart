import 'package:flutter/material.dart';

import '../../../../core/extension/common.dart';
import '../../model/resource.dart';

class ResourceCard extends StatelessWidget {
  const ResourceCard({super.key, required this.resource, this.onTap});

  final Resource resource;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final available = resource.availability;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: context.primaryContainer.withOpacity(.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.primary.withOpacity(.12)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: context.primary.withOpacity(.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.inventory_2_outlined,
                    color: context.primary,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        resource.name,
                        style: context.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 4),

                      Text(
                        resource.role,
                        style: context.bodySmall?.copyWith(
                          color: context.onSurface.withOpacity(.65),
                        ),
                      ),
                    ],
                  ),
                ),

                Icon(Icons.chevron_right_rounded, color: context.primary),
              ],
            ),

            const SizedBox(height: 18),

            Divider(color: context.primary.withOpacity(.08)),

            const SizedBox(height: 14),

            const SizedBox(height: 18),

            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: available
                      ? Colors.green.withOpacity(.12)
                      : Colors.red.withOpacity(.12),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  available ? "Available" : "Unavailable",
                  style: TextStyle(
                    color: available ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
