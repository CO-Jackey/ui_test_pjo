import 'package:flutter/material.dart';

/// 自定義懸浮底部導覽列
class CustomFloatingBottomNav extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<IconData> icons;
  final Color backgroundColor;
  final Color selectedColor;
  final Color unselectedIconColor;
  final Color selectedIconColor;

  const CustomFloatingBottomNav({
    Key? key,
    required this.currentIndex,
    required this.onTap,
    required this.icons,
    this.backgroundColor = const Color(0xFFFF8C42),
    this.selectedColor = Colors.white,
    this.unselectedIconColor = Colors.white,
    this.selectedIconColor = const Color(0xFFFF8C42),
  }) : assert(icons.length == 5, '必須提供5個圖標'),
       super(key: key);

  @override
  State<CustomFloatingBottomNav> createState() => _CustomFloatingBottomNavState();
}

class _CustomFloatingBottomNavState extends State<CustomFloatingBottomNav> 
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleXAnimation;
  late Animation<double> _scaleYAnimation;
  late Animation<double> _positionAnimation;
  
  int _previousIndex = 2; // 記錄上一次的索引，預設中間
  
  @override
  void initState() {
    super.initState();
    _previousIndex = widget.currentIndex;
    
    // 初始化動畫控制器
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    // 史萊姆拉伸動畫序列
    _scaleXAnimation = TweenSequence<double>([
      // 階段1：水平拉伸 (0% - 40%)
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.8)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),
      // 階段2：移動中保持拉伸 (40% - 60%)
      TweenSequenceItem(
        tween: ConstantTween<double>(1.8),
        weight: 20,
      ),
      // 階段3：恢復並輕微壓縮 (60% - 80%)
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.8, end: 0.9)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 20,
      ),
      // 階段4：回彈到正常 (80% - 100%)
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.9, end: 1.0)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 20,
      ),
    ]).animate(_animationController);
    
    // 垂直縮放動畫（與水平相反）
    _scaleYAnimation = TweenSequence<double>([
      // 階段1：垂直壓扁 (0% - 40%)
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.7)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),
      // 階段2：保持壓扁 (40% - 60%)
      TweenSequenceItem(
        tween: ConstantTween<double>(0.7),
        weight: 20,
      ),
      // 階段3：垂直拉伸 (60% - 80%)
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.7, end: 1.2)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 20,
      ),
      // 階段4：回彈到正常 (80% - 100%)
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.2, end: 1.0)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 20,
      ),
    ]).animate(_animationController);
    
    // 位置動畫使用平滑曲線
    _positionAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOutCubic,
    ));
  }
  
  @override
  void didUpdateWidget(CustomFloatingBottomNav oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _previousIndex = oldWidget.currentIndex;
      _animationController.forward(from: 0.0);
    }
  }
  
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          borderRadius: BorderRadius.circular(32.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // 白色圓形選中指示器 - 史萊姆效果
            AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                final startPos = _calculateIndicatorPosition(_previousIndex);
                final endPos = _calculateIndicatorPosition(widget.currentIndex);
                final currentPos = startPos + (endPos - startPos) * _positionAnimation.value;
                
                return Positioned(
                  left: currentPos,
                  top: 7.5,
                  child: Transform.scale(
                    scaleX: _scaleXAnimation.value,
                    scaleY: _scaleYAnimation.value,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: widget.selectedColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: widget.selectedColor.withOpacity(0.4),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            // 5個按鈕
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(
                widget.icons.length,
                (index) {
                  final isSelected = index == widget.currentIndex;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => widget.onTap(index),
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        color: Colors.transparent,
                        child: Center(
                          child: AnimatedScale(
                            scale: isSelected ? 1.1 : 1.0,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            child: Icon(
                              widget.icons[index],
                              color: isSelected 
                                  ? widget.selectedIconColor 
                                  : widget.unselectedIconColor,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 計算白色圓形指示器的位置
  double _calculateIndicatorPosition(int index) {
    // 獲取容器寬度（需扣除 padding）
    final containerWidth = MediaQuery.of(context).size.width - 32; // 左右各16 padding
    final itemWidth = containerWidth / widget.icons.length;
    
    // 計算中心位置
    final centerOffset = (itemWidth - 50) / 2; // 50是圓形寬度
    
    return itemWidth * index + centerOffset;
  }
}