import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';

class AppIcon extends StatelessWidget {
  final String icon;
  final double? height;
  final double? width;
  final Color? color;

  const AppIcon({
    super.key,
    required this.icon,
    this.height,
    this.width,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      icon,
      fit: BoxFit.cover,
      height: height,
      width: width,
      colorFilter: ColorFilter.mode(
        color ?? context.colors.textSecondary,
        BlendMode.srcIn,
      ),
    );
  }
}
