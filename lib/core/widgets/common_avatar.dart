import 'package:cached_network_image/cached_network_image.dart';
import 'package:employee_directory/core/constants/app_colors.dart';
import 'package:employee_directory/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class CommonAvatar extends StatelessWidget {
  final String imageUrl;
  final String initials;
  final double size;
  final Color? borderColor;

  const CommonAvatar({
    super.key,
    required this.imageUrl,
    required this.initials,
    this.size = 48,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = ColoredBox(
      color: AppColors.primaryLight,
      child: Center(
        child: Text(
          initials,
          style: AppTextStyles.heading(
            color: AppColors.primary,
            fontSize: size * 0.34,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );

    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: borderColor != null ? Border.all(color: borderColor!, width: 2) : null,
      ),
      child: ClipOval(
        child: imageUrl.isEmpty
            ? fallback
            : CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => fallback,
                errorWidget: (context, url, error) => fallback,
              ),
      ),
    );
  }
}
