import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wastemonie_mobile_app_v2/core/helpers/helpers.dart';
import 'package:wastemonie_mobile_app_v2/core/style/app_colors.dart';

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

  const ImageView({
    super.key,
    required this.image,
    this.imageSource = FileSource.asset,
    this.width,
    this.height,
    this.color,
    this.scale = 1.0,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    Widget child = SizedBox.shrink();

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
      child = Image.network(
        image,
        width: width,
        height: height,
        color: color,
        scale: scale,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;

          return Container(
            width: width ?? 50,
            height: height ?? 50,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppHelpers.isDarkMode(context)
                  ? AppColors.grey
                  : AppColors.grey12,
            ),
            child: CupertinoActivityIndicator(),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: width ?? 50,
            height: height ?? 50,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppHelpers.isDarkMode(context)
                  ? AppColors.grey
                  : AppColors.grey12,
            ),
            child: Icon(Icons.image),
          );
        },
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 0),
      child: child,
    );
  }
}
