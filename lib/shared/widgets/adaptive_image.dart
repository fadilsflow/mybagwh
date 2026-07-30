import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mybagwh/app/theme/app_colors.dart';

/// Renders bundled catalog assets and remote images through the correct
/// provider on Android, iOS, and Web.
class AdaptiveImage extends StatelessWidget {
  final String? source;
  final BoxFit fit;
  final Alignment alignment;
  final double? width;
  final double? height;
  final Widget? fallback;

  const AdaptiveImage({
    super.key,
    required this.source,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.width,
    this.height,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    final value = source?.trim() ?? '';
    final fallbackWidget =
        fallback ??
        const Center(
          child: Icon(
            Icons.shopping_bag_outlined,
            color: AppColors.textHint,
            size: 40,
          ),
        );

    if (value.startsWith('assets/')) {
      return Image.asset(
        value,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        errorBuilder: (_, error, stackTrace) => fallbackWidget,
      );
    }

    final uri = Uri.tryParse(value);
    if (uri != null && (uri.scheme == 'https' || uri.scheme == 'http')) {
      return CachedNetworkImage(
        imageUrl: value,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        placeholder: (_, url) => fallbackWidget,
        errorWidget: (_, url, error) => fallbackWidget,
      );
    }

    return fallbackWidget;
  }
}
