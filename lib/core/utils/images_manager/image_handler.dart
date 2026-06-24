import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:task_manager/core/utils/images_manager/assets_images.dart';

enum ImageSourceType { network, asset, file }

class ImageHandler {
  static Widget load(
    String? urlOrPath, {
    BoxFit fit = BoxFit.cover,
    double? width,
    double? height,
    String? placeholderPath,
    String? cacheKey,
    ImageSourceType sourceType = ImageSourceType.network,
  }) {
    final fallback = placeholderPath ?? AssetsImages.dummyProfile;

    if (urlOrPath == null || urlOrPath.isEmpty) {
      return Image.asset(fallback, fit: fit, width: width, height: height);
    }

    switch (sourceType) {
      case ImageSourceType.asset:
        return Image.asset(urlOrPath, fit: fit, width: width, height: height);
      case ImageSourceType.file:
        return Image.file(
          File(urlOrPath),
          fit: fit,
          width: width,
          height: height,
        );
      case ImageSourceType.network:
        return CachedNetworkImage(
          imageUrl: urlOrPath,
          cacheKey: cacheKey ?? urlOrPath,
          fit: fit,
          width: width,
          height: height,
          placeholder: (context, url) => _buildShimmer(width, height),
          errorWidget: (context, url, error) =>
              Image.asset(fallback, fit: fit, width: width, height: height),
        );
    }
  }

  static Widget _buildShimmer(double? width, double? height) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(width: width, height: height, color: Colors.white),
    );
  }

  static Future<void> preCache(String url, BuildContext context) async {
    try {
      await precacheImage(CachedNetworkImageProvider(url), context);
    } catch (e) {
      // ignore errors
    }
  }
}
