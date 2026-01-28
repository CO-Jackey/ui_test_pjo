import 'package:flutter/material.dart';
import 'widgets/cards/base_card_widget.dart';
import 'widgets/cards/multi_column_card.dart';
import 'widgets/cards/health_metric_content.dart';
import 'widgets/cards/mood_content.dart';
import 'widgets/cards/environment_card.dart';
import 'widgets/cards/calories_content.dart';

class TestCardsPage extends StatefulWidget {
  const TestCardsPage({Key? key}) : super(key: key);

  @override
  State<TestCardsPage> createState() => _TestCardsPageState();
}

class _TestCardsPageState extends State<TestCardsPage> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
          ? const Color(0xFF1C1C1E)
          : const Color(0xFFF2F2F7),
      appBar: AppBar(
        title: const Text('模組化卡片測試'),
        backgroundColor: isDarkMode ? const Color(0xFF2C2C2E) : Colors.white,
        foregroundColor: isDarkMode ? Colors.white : Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              setState(() {
                isDarkMode = !isDarkMode;
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 說明文字
            // Text(
            //   '完整主頁面示範',
            //   style: TextStyle(
            //     fontSize: 20,
            //     fontWeight: FontWeight.bold,
            //     color: isDarkMode ? Colors.white : Colors.black,
            //   ),
            // ),
            const SizedBox(height: 25),

            // const SizedBox(height: 18),
            // 第一排：Mood + 溫濕度（1:1）
            Row(
              children: [
                Expanded(
                  child: BaseCardWidget(
                    isDarkMode: isDarkMode,
                    child: MoodContent(emoji: '🐕', isDarkMode: isDarkMode),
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

            const SizedBox(height: 16),

            // 第二排：健康數據（一個大卡片，自動劃分三欄）
            MultiColumnCard(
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

            const SizedBox(height: 16),

            // 卡路里卡片（佔滿寬度）
            BaseCardWidget(
              isDarkMode: isDarkMode,
              child: CaloriesContent(
                burned: 109,
                feed: 80,
                goal: 50,
                isDarkMode: isDarkMode,
              ),
            ),

            // const SizedBox(height: 32),

            // 額外測試：2 欄位的 MultiColumnCard
            // Text(
            //   '額外測試：2 欄位卡片',
            //   style: TextStyle(
            //     fontSize: 16,
            //     fontWeight: FontWeight.bold,
            //     color: isDarkMode ? Colors.white : Colors.black,
            //   ),
            // ),
            // const SizedBox(height: 12),

            // MultiColumnCard(
            //   isDarkMode: isDarkMode,
            //   children: [
            //     Padding(
            //       padding: const EdgeInsets.all(16),
            //       child: Column(
            //         children: [
            //           const Icon(
            //             Icons.water_drop,
            //             size: 40,
            //             color: Colors.blue,
            //           ),
            //           const SizedBox(height: 8),
            //           Text(
            //             '2.5L',
            //             style: TextStyle(
            //               fontSize: 24,
            //               fontWeight: FontWeight.bold,
            //               color: isDarkMode ? Colors.white : Colors.black,
            //             ),
            //           ),
            //           Text(
            //             'Water',
            //             style: TextStyle(
            //               fontSize: 12,
            //               color: isDarkMode ? Colors.white70 : Colors.black54,
            //             ),
            //           ),
            //         ],
            //       ),
            //     ),
            //     Padding(
            //       padding: const EdgeInsets.all(16),
            //       child: Column(
            //         children: [
            //           const Icon(Icons.bedtime, size: 40, color: Colors.purple),
            //           const SizedBox(height: 8),
            //           Text(
            //             '7.5h',
            //             style: TextStyle(
            //               fontSize: 24,
            //               fontWeight: FontWeight.bold,
            //               color: isDarkMode ? Colors.white : Colors.black,
            //             ),
            //           ),
            //           Text(
            //             'Sleep',
            //             style: TextStyle(
            //               fontSize: 12,
            //               color: isDarkMode ? Colors.white70 : Colors.black54,
            //             ),
            //           ),
            //         ],
            //       ),
            //     ),
            //   ],
            // ),

            // const SizedBox(height: 32),

            // // 測試重點說明
            // Container(
            //   padding: const EdgeInsets.all(16),
            //   decoration: BoxDecoration(
            //     color: isDarkMode
            //         ? Colors.orange.withOpacity(0.2)
            //         : Colors.orange.withOpacity(0.1),
            //     borderRadius: BorderRadius.circular(12),
            //   ),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Text(
            //         '✅ 測試重點',
            //         style: TextStyle(
            //           fontSize: 16,
            //           fontWeight: FontWeight.bold,
            //           color: isDarkMode
            //               ? Colors.orange.shade300
            //               : Colors.orange.shade700,
            //         ),
            //       ),
            //       const SizedBox(height: 8),
            //       Text(
            //         '1. 切換深淺色模式，觀察所有卡片變化\n'
            //         '2. 健康數據區是「一個卡片」，有統一陰影和分隔線\n'
            //         '3. Mood 和溫濕度是 1:1 平均分配\n'
            //         '4. MultiColumnCard 可以自動處理 2 欄或 3 欄\n'
            //         '5. 確認在不同螢幕寬度下都正常顯示',
            //         style: TextStyle(
            //           fontSize: 14,
            //           height: 1.5,
            //           color: isDarkMode ? Colors.white70 : Colors.black87,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
