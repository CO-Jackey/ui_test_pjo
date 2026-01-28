import 'package:flutter/material.dart';
import 'base_card_widget.dart';

/// 多欄位卡片 - 自動在 children 之間加入分隔線
class MultiColumnCard extends StatelessWidget {
  final List<Widget> children;
  final bool isDarkMode;
  final EdgeInsets? padding;
  final double borderRadius;
  final Color? dividerColor;
  final double dividerThickness;

  const MultiColumnCard({
    Key? key,
    required this.children,
    this.isDarkMode = false,
    this.padding,
    this.borderRadius = 16,
    this.dividerColor,
    this.dividerThickness = 1,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 如果只有一個 child，不需要分隔線
    if (children.length == 1) {
      return BaseCardWidget(
        isDarkMode: isDarkMode,
        padding: padding,
        borderRadius: borderRadius,
        child: children.first,
      );
    }

    // 建立帶分隔線的 Row children
    List<Widget> rowChildren = [];

    for (int i = 0; i < children.length; i++) {
      rowChildren.add(Expanded(child: children[i]));

      // 如果不是最後一個，加入分隔線
      if (i < children.length - 1) {
        rowChildren.add(
          Container(
            width: dividerThickness,
            color:
                dividerColor ??
                (isDarkMode
                    ? Colors.white.withOpacity(0.1)
                    : Colors.black.withOpacity(0.1)),
          ),
        );
      }
    }

    return BaseCardWidget(
      isDarkMode: isDarkMode,
      padding: padding ?? EdgeInsets.zero, // 多欄位時外層不要 padding
      borderRadius: borderRadius,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rowChildren,
        ),
      ),
    );
  }
}
