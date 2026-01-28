import 'package:flutter/material.dart';

/// 卡路里內容組件
class CaloriesContent extends StatelessWidget {
  final int burned;
  final int feed;
  final int goal;
  final bool isDarkMode;

  const CaloriesContent({
    Key? key,
    this.burned = 109,
    this.feed = 80,
    this.goal = 50,
    this.isDarkMode = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 獲取可用高度和寬度
        final availableHeight = constraints.maxHeight;
        final availableWidth = constraints.maxWidth;

        // 動態計算尺寸
        final titleFontSize = (availableHeight * 0.1).clamp(14.0, 18.0);
        final unitFontSize = (availableHeight * 0.075).clamp(10.0, 13.0);
        final ringSize = (availableHeight * 0.35).clamp(45.0, 70.0);
        final ringValueFontSize = (ringSize * 0.25).clamp(12.0, 18.0);
        final labelFontSize = (availableHeight * 0.075).clamp(10.0, 13.0);
        final buttonHeight = (availableHeight * 0.15).clamp(32.0, 44.0);
        final buttonFontSize = (availableHeight * 0.09).clamp(12.0, 16.0);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 標題行
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Calories',
                  style: TextStyle(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                  ),
                ),
                Text(
                  'kcal',
                  style: TextStyle(
                    fontSize: unitFontSize,
                    color: isDarkMode ? Colors.white60 : Colors.black45,
                  ),
                ),
              ],
            ),

            SizedBox(height: availableHeight * 0.08),

            // 三個圓形進度環（佔主要空間）
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildCalorieRing(
                    burned,
                    'Burned',
                    Colors.red,
                    ringSize,
                    ringValueFontSize,
                    labelFontSize,
                  ),
                  _buildCalorieRing(
                    feed,
                    'Feed',
                    Colors.blue,
                    ringSize,
                    ringValueFontSize,
                    labelFontSize,
                  ),
                  _buildCalorieRing(
                    goal,
                    'Goal',
                    Colors.green,
                    ringSize,
                    ringValueFontSize,
                    labelFontSize,
                  ),
                ],
              ),
            ),

            SizedBox(height: availableHeight * 0.05),

            // Record 按鈕
            Center(
              child: Container(
                height: buttonHeight,
                padding: EdgeInsets.symmetric(
                  horizontal: availableWidth * 0.15,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(buttonHeight / 2),
                ),
                child: Center(
                  child: Text(
                    '✚ Record',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: buttonFontSize,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCalorieRing(
    int value,
    String label,
    Color color,
    double size,
    double valueFontSize,
    double labelFontSize,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 圓形進度環
        SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: size,
                height: size,
                child: CircularProgressIndicator(
                  value: value / 120, // 假設最大值 120
                  strokeWidth: size * 0.08,
                  backgroundColor: isDarkMode
                      ? Colors.white.withOpacity(0.1)
                      : Colors.black.withOpacity(0.1),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value.toString(),
                  style: TextStyle(
                    fontSize: valueFontSize,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: size * 0.12),
        Text(
          label,
          style: TextStyle(
            fontSize: labelFontSize,
            color: isDarkMode ? Colors.white70 : Colors.black54,
          ),
        ),
      ],
    );
  }
}
