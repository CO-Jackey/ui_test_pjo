import 'package:flutter/material.dart';

/// 基礎卡片外殼 - 只負責裝飾，不管大小
class BaseCardWidget extends StatelessWidget {
  final Widget child;
  final bool isDarkMode;
  final EdgeInsets? padding;
  final double borderRadius;
  final Color? customBackgroundColor;
  final List<BoxShadow>? customShadows;
  
  const BaseCardWidget({
    Key? key,
    required this.child,
    this.isDarkMode = false,
    this.padding,
    this.borderRadius = 16,
    this.customBackgroundColor,
    this.customShadows,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 預設背景色
    final backgroundColor = customBackgroundColor ?? 
        (isDarkMode ? const Color(0xFF2C2C2E) : Colors.white);
    
    // 預設陰影
    final shadows = customShadows ?? [
      BoxShadow(
        color: isDarkMode 
            ? Colors.black.withOpacity(0.3)
            : Colors.black.withOpacity(0.08),
        blurRadius: isDarkMode ? 8 : 12,
        offset: Offset(0, isDarkMode ? 2 : 4),
      ),
    ];

    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: shadows,
      ),
      child: child,
    );
  }
}