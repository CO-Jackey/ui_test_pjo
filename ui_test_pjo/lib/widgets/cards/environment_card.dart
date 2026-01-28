import 'package:flutter/material.dart';

class EnvironmentCard extends StatelessWidget {
  final int humidity;
  final int temperature;
  final bool isDarkMode;

  const EnvironmentCard({
    Key? key,
    required this.humidity,
    required this.temperature,
    this.isDarkMode = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 獲取可用高度
        final availableHeight = constraints.maxHeight;

        // 每個 section 佔一半高度
        final sectionHeight = availableHeight / 2;

        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: isDarkMode
                    ? Colors.black.withOpacity(0.3)
                    : Colors.black.withOpacity(0.08),
                blurRadius: isDarkMode ? 8 : 12,
                offset: Offset(0, isDarkMode ? 2 : 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Column(
              children: [
                // 上半部：藍色背景 + 濕度
                _buildSection(
                  height: sectionHeight,
                  isBottom: false,
                  backgroundColor: isDarkMode
                      ? Colors.blue.shade900
                      : Colors.blue.shade50,
                  icon: Icons.water_drop,
                  iconColor: isDarkMode
                      ? Colors.blue.shade700
                      : Colors.blue.shade200,
                  label: 'Ambient\nHumidity',
                  value: '$humidity',
                  unit: '%',
                  labelColor: isDarkMode
                      ? Colors.blue.shade200
                      : Colors.blue.shade600,
                  valueColor: isDarkMode ? Colors.white : Colors.black87,
                ),
                // 下半部：粉紅色背景 + 溫度
                _buildSection(
                  height: sectionHeight,
                  isBottom: true,
                  backgroundColor: isDarkMode
                      ? Colors.red.shade900
                      : Colors.red.shade50,
                  icon: Icons.thermostat,
                  iconColor: isDarkMode
                      ? Colors.red.shade700
                      : Colors.red.shade200,
                  label: 'Ambient\nTemp',
                  value: '$temperature',
                  unit: '°C',
                  labelColor: isDarkMode
                      ? Colors.red.shade200
                      : Colors.red.shade600,
                  valueColor: isDarkMode ? Colors.white : Colors.black87,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSection({
    required double height,
    required bool isBottom,
    required Color backgroundColor,
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required String unit,
    required Color labelColor,
    required Color valueColor,
  }) {
    // 根據高度動態計算字體大小
    final labelFontSize = (height * 0.16).clamp(11.0, 15.0);
    final valueFontSize = (height * 0.45).clamp(28.0, 45.0);
    final unitFontSize = (height * 0.18).clamp(13.0, 18.0);
    final iconSize = (height * 0.9).clamp(60.0, 90.0);

    return Container(
      height: height,
      color: backgroundColor,
      child: Stack(
        children: [
          // 背景裝飾圖示
          Positioned(
            right: isBottom ? null : -10,
            left: isBottom ? -10 : null,
            top: (height - iconSize) / 2,
            child: Icon(
              icon,
              size: iconSize,
              color: iconColor.withOpacity(0.3),
            ),
          ),
          // 前景內容
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: height * 0.18,
              vertical: height * 0.15,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 標籤
                Expanded(
                  flex: 3,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: labelFontSize,
                          color: labelColor,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                // 數值 + 單位
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: value,
                              style: TextStyle(
                                fontSize: valueFontSize,
                                fontWeight: FontWeight.bold,
                                color: valueColor,
                                height: 1.0,
                              ),
                            ),
                            TextSpan(
                              text: unit,
                              style: TextStyle(
                                fontSize: unitFontSize,
                                color: valueColor.withOpacity(0.6),
                                height: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
