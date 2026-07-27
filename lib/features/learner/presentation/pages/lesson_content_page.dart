import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/asset_entity.dart';
import '../../domain/entities/lesson_entity.dart';
import '../cubit/lesson_content_cubit.dart';
import '../cubit/lesson_content_state.dart';

class LessonContentPage extends StatefulWidget {
  final LessonEntity lesson;

  const LessonContentPage({super.key, required this.lesson});

  @override
  State<LessonContentPage> createState() => _LessonContentPageState();
}

class _LessonContentPageState extends State<LessonContentPage> {
  @override
  void initState() {
    super.initState();
    context.read<LessonContentCubit>().loadContent(widget.lesson);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<LessonContentCubit, LessonContentState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primaryDark),
            ),
            error: (failure) => _ErrorBody(
              message: failure.message,
              onRetry: () => context
                  .read<LessonContentCubit>()
                  .loadContent(widget.lesson),
            ),
            loaded: (lesson, assets, _) => _LoadedBody(
              lesson: lesson,
              assets: assets,
            ),
          );
        },
      ),
    );
  }
}

// ─── Loaded body ──────────────────────────────────────────────
class _LoadedBody extends StatelessWidget {
  final LessonEntity lesson;
  final List<AssetEntity> assets;

  const _LoadedBody({required this.lesson, required this.assets});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // Categorize assets
    final pdfAssets = assets.where((a) => a.isPdf).toList();
    final imageAssets = assets.where((a) => a.isImage).toList();
    final videoAssets = assets.where((a) => a.isVideo).toList();

    return CustomScrollView(
      slivers: [
        // ─── Video / Cover Image Section ─────────────────────
        SliverToBoxAdapter(
          child: _VideoSection(
            imageUrl: lesson.imageUrl,
            hasVideo: videoAssets.isNotEmpty,
            videoAsset: videoAssets.isNotEmpty ? videoAssets.first : null,
          ),
        ),

        // ─── Title & Description ─────────────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.title,
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurface,
                  ),
                ),
                if (lesson.description != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    lesson.description!,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        // ─── PDFs Section ────────────────────────────────────
        if (pdfAssets.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 32, 16, 12),
              child: Text(
                'PDFs',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _AssetTile(
                    asset: pdfAssets[index],
                    icon: Icons.picture_as_pdf,
                    iconBgColor: const Color(0xFFFFDBCB), // tertiary-fixed
                    iconColor: const Color(0xFF793D1A), // on-tertiary-container
                  ),
                ),
                childCount: pdfAssets.length,
              ),
            ),
          ),
        ],

        // ─── Gallery Section ─────────────────────────────────
        if (imageAssets.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
              child: Text(
                'Gallery',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 200,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: imageAssets.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) => _GalleryItem(
                  asset: imageAssets[index],
                ),
              ),
            ),
          ),
        ],

        // Bottom padding
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }
}

// ─── Video / Cover Section ────────────────────────────────────
class _VideoSection extends StatelessWidget {
  final String? imageUrl;
  final bool hasVideo;
  final AssetEntity? videoAsset;

  const _VideoSection({
    this.imageUrl,
    required this.hasVideo,
    this.videoAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Cover image
        AspectRatio(
          aspectRatio: 16 / 9,
          child: imageUrl != null
              ? CachedNetworkImage(
                  imageUrl: imageUrl!,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => Container(
                    color: AppColors.surfaceContainerLow,
                    child: const Center(
                      child: Icon(Icons.image, size: 48, color: AppColors.neutral),
                    ),
                  ),
                  errorWidget: (_, _, _) => Container(
                    color: AppColors.surfaceContainerLow,
                    child: const Center(
                      child: Icon(Icons.broken_image,
                          size: 48, color: AppColors.neutral),
                    ),
                  ),
                )
              : Container(
                  color: AppColors.surfaceContainerLow,
                  child: const Center(
                    child: Icon(Icons.play_circle_outline,
                        size: 64, color: AppColors.neutral),
                  ),
                ),
        ),

        // Play button overlay
        if (hasVideo)
          Positioned.fill(
            child: Center(
              child: Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: AppColors.primaryDark,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: AppColors.white,
                  size: 32,
                ),
              ),
            ),
          ),

        // Video gradient overlay at bottom
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.6),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // Back button
        Positioned(
          top: MediaQuery.of(context).padding.top + 8,
          left: 8,
          child: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            style: IconButton.styleFrom(
              backgroundColor: Colors.black.withValues(alpha: 0.3),
            ),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
        ),

        // Fullscreen button
        if (hasVideo)
          Positioned(
            bottom: 12,
            right: 12,
            child: Icon(
              Icons.fullscreen,
              color: Colors.white.withValues(alpha: 0.8),
              size: 28,
            ),
          ),
      ],
    );
  }
}

// ─── Asset Tile (PDF/Doc) ─────────────────────────────────────
class _AssetTile extends StatelessWidget {
  final AssetEntity asset;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;

  const _AssetTile({
    required this.asset,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _downloadAsset(context),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.outlineVariant),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              // Icon
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 16),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      asset.originalFilename,
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${asset.formattedFileSize} • ${asset.typeLabel}',
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.outline,
                      ),
                    ),
                  ],
                ),
              ),

              // Download icon
              Icon(
                Icons.download_outlined,
                color: AppColors.outline,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _downloadAsset(BuildContext context) async {
    final cubit = context.read<LessonContentCubit>();
    final url = await cubit.getDownloadUrl(asset.id);
    if (url != null) {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to get download link')),
        );
      }
    }
  }
}

// ─── Gallery Item ─────────────────────────────────────────────
class _GalleryItem extends StatelessWidget {
  final AssetEntity asset;

  const _GalleryItem({required this.asset});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image thumbnail
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: GestureDetector(
            onTap: () => _openImage(context),
            child: Container(
              width: 256,
              height: 160,
              color: AppColors.surfaceContainer,
              child: const Center(
                child: Icon(Icons.image, size: 40, color: AppColors.neutral),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 256,
          child: Text(
            asset.originalFilename,
            style: textTheme.labelSmall?.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Future<void> _openImage(BuildContext context) async {
    final cubit = context.read<LessonContentCubit>();
    final url = await cubit.getDownloadUrl(asset.id);
    if (url != null) {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }
}

// ─── Error body ───────────────────────────────────────────────
class _ErrorBody extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorBody({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
