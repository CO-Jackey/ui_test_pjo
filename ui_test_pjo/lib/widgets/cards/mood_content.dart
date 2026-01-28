import 'package:flutter/material.dart';

/// Mood 內容組件
class MoodContent extends StatelessWidget {
  final String emoji;
  final bool isDarkMode;

  const MoodContent({Key? key, this.emoji = '😊', this.isDarkMode = false})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 獲取可用高度
        final availableHeight = constraints.maxHeight;

        // 動態計算字體大小
        final titleFontSize = (availableHeight * 0.12).clamp(14.0, 18.0);
        final emojiFontSize = (availableHeight * 0.5).clamp(40.0, 80.0);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 標題
            Text(
              'Mood',
              style: TextStyle(
                fontSize: titleFontSize,
                fontWeight: FontWeight.w500,
                color: isDarkMode ? Colors.white70 : Colors.black54,
              ),
            ),

            SizedBox(height: availableHeight * 0.08), // 8% 間距
            // Emoji（佔剩餘空間）
            Expanded(
              child: Center(
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: Text(emoji, style: TextStyle(fontSize: emojiFontSize)),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
