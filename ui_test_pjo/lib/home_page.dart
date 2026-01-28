import 'package:flutter/material.dart';
import 'package:ui_test_pjo/widgets/cards/base_card_widget.dart';
import 'package:ui_test_pjo/widgets/cards/multi_column_card.dart';
import 'package:ui_test_pjo/widgets/cards/health_metric_content.dart';
import 'package:ui_test_pjo/widgets/cards/mood_content.dart';
import 'package:ui_test_pjo/widgets/cards/environment_card.dart';
import 'package:ui_test_pjo/widgets/cards/calories_content.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;

  const HomePage({Key? key, this.isDarkMode = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
          ? const Color(0xFF1C1C1E)
          : const Color(0xFFF2F2F7),
      body: SafeArea(
        child: Column(
          children: [
            // ════════════════════════════════════════
            // 第一塊：頂部狀態欄（固定 60px）
            // ════════════════════════════════════════
            Container(
              height: 60,
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    // backgroundImage: AssetImage('assets/dog_avatar.png'),
                    // 如果沒有圖片，用 Icon 替代
                    child: Icon(Icons.pets, color: Colors.white),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Running',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Icon(Icons.arrow_drop_down, color: Colors.white),
                  const Spacer(),
                  const Icon(Icons.bluetooth, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.battery_full, color: Colors.green, size: 18),
                        SizedBox(width: 4),
                        Text(
                          '100%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ════════════════════════════════════════
            // 主要內容區（用 Expanded 包起來）
            // ════════════════════════════════════════
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    // ════════════════════════════════
                    // 第二塊：Mood + 溫濕度（flex: 25）
                    // ════════════════════════════════
                    const SizedBox(height: 16),

                    Expanded(
                      flex: 10,
                      child: Row(
                        children: [
                          Expanded(
                            child: BaseCardWidget(
                              isDarkMode: isDarkMode,
                              child: MoodContent(
                                emoji: '🐕',
                                isDarkMode: isDarkMode,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: EnvironmentCard(
                              humidity: 99,
                              temperature: 35,
                              isDarkMode: isDarkMode,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ════════════════════════════════
                    // 第三塊：健康數據（flex: 32）
                    // ════════════════════════════════
                    Expanded(
                      flex: 13,
                      child: MultiColumnCard(
                        isDarkMode: isDarkMode,
                        children: [
                          HealthMetricContent(
                            icon: Icons.favorite,
                            title: 'Heart Rate',
                            value: '120',
                            unit: 'BPM',
                            status: 'In Range',
                            statusColor: Colors.green,
                            isDarkMode: isDarkMode,
                          ),
                          HealthMetricContent(
                            icon: Icons.air,
                            title: 'Breath Rate',
                            value: '143',
                            unit: 'BPM',
                            status: 'Elevated',
                            statusColor: Colors.red,
                            isDarkMode: isDarkMode,
                          ),
                          HealthMetricContent(
                            icon: Icons.directions_walk,
                            title: 'Step Count',
                            value: '96',
                            unit: 'Steps',
                            status: 'Decreased',
                            statusColor: Colors.orange,
                            isDarkMode: isDarkMode,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ════════════════════════════════
                    // 第四塊：卡路里（flex: 33）
                    // ════════════════════════════════
                    Expanded(
                      flex: 15,
                      child: BaseCardWidget(
                        isDarkMode: isDarkMode,
                        child: CaloriesContent(
                          burned: 109,
                          feed: 80,
                          goal: 50,
                          isDarkMode: isDarkMode,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
