import 'package:flutter/material.dart';

/// 健康數據內容組件
class HealthMetricContent extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String unit;
  final String status;
  final Color statusColor;
  final bool isDarkMode;

  const HealthMetricContent({
    Key? key,
    required this.icon,
    required this.title,
    required this.value,
    required this.unit,
    required this.status,
    required this.statusColor,
    this.isDarkMode = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 獲取可用高度
        final availableHeight = constraints.maxHeight;

        // 動態計算尺寸（根據可用高度的比例）
        final iconSize = (availableHeight * 0.2).clamp(20.0, 32.0);
        final titleFontSize = (availableHeight * 0.08).clamp(10.0, 13.0);
        final valueFontSize = (availableHeight * 0.25).clamp(24.0, 40.0);
        final unitFontSize = (availableHeight * 0.08).clamp(10.0, 13.0);
        final statusFontSize = (availableHeight * 0.07).clamp(9.0, 12.0);

        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: availableHeight * 0.08,
            horizontal: 8,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 圖示
              Icon(
                icon,
                size: iconSize,
                color: isDarkMode ? Colors.white30 : Colors.black12,
              ),

              SizedBox(height: availableHeight * 0.04),

              // 標題
              Text(
                title,
                style: TextStyle(
                  fontSize: titleFontSize,
                  color: isDarkMode ? Colors.white70 : Colors.black54,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              SizedBox(height: availableHeight * 0.02),

              // 數值（用 FittedBox 防止溢出）
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: valueFontSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ),
              ),

              // 單位
              Text(
                unit,
                style: TextStyle(
                  fontSize: unitFontSize,
                  color: isDarkMode ? Colors.white60 : Colors.black45,
                ),
              ),

              SizedBox(height: availableHeight * 0.02),

              // 狀態
              Text(
                status,
                style: TextStyle(
                  fontSize: statusFontSize,
                  fontWeight: FontWeight.w500,
                  color: statusColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }
}
