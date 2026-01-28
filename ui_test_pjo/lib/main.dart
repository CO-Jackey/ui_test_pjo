import 'package:flutter/material.dart';
import 'package:ui_test_pjo/home_page.dart';
import 'package:ui_test_pjo/widgets/CustomFloatingBottomNav.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Bottom Nav Demo',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const MyPage(),
    );
  }
}

class MyPage extends StatefulWidget {
  const MyPage({Key? key}) : super(key: key);

  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  int _currentIndex = 2; // 預設選中中間的首頁

  // 定義5個圖標（你可以根據需求替換）
  final List<IconData> _navIcons = [
    Icons.pets, // 左1 - 寵物/心情
    Icons.calendar_today, // 左2 - 日曆
    Icons.home_rounded, // 中間 - 首頁
    Icons.restaurant, // 右2 - 飲食記錄
    Icons.menu, // 右3 - 選單
  ];

  // 對應的頁面（示例）
  final List<Widget> _pages = [
    const Center(child: Text('寵物/心情頁面', style: TextStyle(fontSize: 24))),
    const Center(child: Text('日曆頁面', style: TextStyle(fontSize: 24))),
    HomePage(), // 首頁
    const Center(child: Text('飲食記錄頁面', style: TextStyle(fontSize: 24))),
    const Center(child: Text('選單頁面', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: _pages[_currentIndex],
        // 使用 Stack 讓底部導覽列浮在內容上方
        bottomNavigationBar: CustomFloatingBottomNav(
          currentIndex: _currentIndex,
          icons: _navIcons,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          // 可選：自定義顏色
          // backgroundColor: const Color(0xFFFF8C42),
          // selectedColor: Colors.white,
          // unselectedIconColor: Colors.white,
          // selectedIconColor: const Color(0xFFFF8C42),
        ),
      ),
    );
  }
}
