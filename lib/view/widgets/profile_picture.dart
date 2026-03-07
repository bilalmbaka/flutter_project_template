import 'package:flutter/material.dart';
import 'package:wastemonie_mobile_app_v2/view/widgets/image_view.dart';

class ProfilePicture extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;
  final FileSource imageSource;

  const ProfilePicture({
    super.key,
    required this.imageUrl,
    this.width = 50,
    this.height = 50,
    this.imageSource = FileSource.network,
  });

  @override
  Widget build(BuildContext context) {
    return ImageView(
      image: imageUrl,
      imageSource: imageSource,
      width: width,
      height: height,
      borderRadius: 10000,
    );
  }
}
