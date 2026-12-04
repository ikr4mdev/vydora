import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_radius.dart';
import 'package:vydora/app/theme/app_sizes.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';

class RecentFileCard extends StatelessWidget {
  const RecentFileCard({
    super.key,
    required this.fileName,
    required this.fileType,
    required this.date,
    required this.fileSize,
    required this.icon,
    this.mediaUrl,
  });

  final String fileName;
  final String fileType;
  final String date;
  final String fileSize;
  final IconData icon;
  final String? mediaUrl;

  @override
  Widget build(BuildContext context) {
    final imageUrl = mediaUrl;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColorScheme.surfaceContainer,
        borderRadius: AppRadius.md,
      ),

      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          if (imageUrl != null) ...[
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  ColoredBox(color: AppColorScheme.surfaceContainer),
            ),
            // Blurred dark overlay
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5),
              child: Container(
                color: Colors.black.withValues(alpha: 0.7),
              ),
            ),
          ],

          // Foreground content
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColorScheme.surfaceContainerLowest,
                        borderRadius: AppRadius.md,
                      ),
                      child: ExcludeSemantics(
                        child: Icon(
                          icon,
                          color: AppColorScheme.actionAccent,
                          size: AppSizes.iconLarge,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColorScheme.surfaceContainerLowest,
                        borderRadius: AppRadius.full,
                      ),
                      child: Text(
                        fileType,
                        style: AppTypography.label.copyWith(
                          color: AppColorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fileName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.headingSmall.copyWith(
                        color: AppColorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      date,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.label.copyWith(
                        color: AppColorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      fileSize,
                      style: AppTypography.body.copyWith(
                        color: AppColorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
