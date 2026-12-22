import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../loader/primary_shimmer.dart';
import '../loader/skeleton_box.dart';

class PrimaryCachedImage extends StatelessWidget {
  const PrimaryCachedImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
    this.placeholder,
    this.errorPlaceholder,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final Widget? placeholder;
  final Widget? errorPlaceholder;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: borderRadius,
    child: CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) =>
          placeholder ??
          PrimaryShimmer(
            child: SkeletonBox(width: width, height: height),
          ),
      errorWidget: (context, url, error) =>
          errorPlaceholder ??
          Container(
            width: width,
            height: height,
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            alignment: Alignment.center,
            child: Icon(
              Icons.broken_image_outlined,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
    ),
  );
}
