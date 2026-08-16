import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:scaffold/core/helpers/helpers.dart';
import 'package:scaffold/core/style/app_colors.dart';

enum FileSource { asset, storage, network }

class ImageView extends StatelessWidget {
  final String image;
  final FileSource imageSource;
  final double? width;
  final double? height;
  final Color? color;
  final double scale;
  final BoxFit fit;
  final double? borderRadius;
  final Alignment alignment;

  const ImageView({
    super.key,
    required this.image,
    this.imageSource = FileSource.asset,
    this.width,
    this.height,
    this.color,
    this.scale = 1.0,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    Widget child = const SizedBox.shrink();

    if (imageSource == FileSource.asset) {
      if (image.endsWith('svg')) {
        child = SvgPicture.asset(
          image,
          width: width,
          height: height,
          colorFilter: color != null
              ? ColorFilter.mode(color!, BlendMode.srcIn)
              : null,
          fit: fit,
        );
      } else {
        child = Image.asset(
          image,
          width: width,
          height: height,
          color: color,
          scale: scale,
          fit: fit,
        );
      }
    }
    if (imageSource == FileSource.storage) {
      child = Image.file(
        File(image),
        width: width,
        height: height,
        color: color,
        scale: scale,
        fit: fit,
      );
    }
    if (imageSource == FileSource.network) {
      child = CachedNetworkImage(
        imageUrl: image,
        fit: fit,
        color: color,
        alignment: alignment,
        progressIndicatorBuilder: (context, child, downloadProgress) {
          return Container(
            width: width ?? 50,
            height: height ?? 50,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppHelpers.isDarkMode(context)
                  ? AppColors.grey
                  : AppColors.grey12,
            ),
            child: const CupertinoActivityIndicator(),
          );
        },
        errorWidget: (context, error, stackTrace) => Container(
          width: width ?? 50,
          height: height ?? 50,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppHelpers.isDarkMode(context)
                ? AppColors.grey
                : AppColors.grey12,
          ),
          child: const Icon(Icons.image),
        ),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 0),
      child: child,
    );
  }
}
