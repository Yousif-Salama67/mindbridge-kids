import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';

class CustomBottomNavBar extends StatefulWidget {
  final ValueChanged<int>? onTap;
  final int initialIndex;

  const CustomBottomNavBar({super.key, this.onTap, this.initialIndex = 2});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  late int currentIndex;

  final List<NavItem> items = [
    NavItem(title: 'الأنشطة', iconPath: favoriteIcon),
    NavItem(title: 'التواصل', iconPath: activityIcon),
    NavItem(title: 'الرئيسية', iconPath: homeIcon),
    NavItem(title: 'تقدمي', iconPath: progressIcon),
    NavItem(title: 'صفحتي', iconPath: profileIcon),
  ];

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }

  @override
  void didUpdateWidget(covariant CustomBottomNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialIndex != widget.initialIndex) {
      currentIndex = widget.initialIndex;
    }
  }

  void changeTab(int index) {
    if (currentIndex == index) return;

    setState(() {
      currentIndex = index;
    });

    widget.onTap?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: MyColors.cardSurfaceColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(items.length, (index) {
            final isSelected = currentIndex == index;

            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => changeTab(index),
                child: _NavBarItem(item: items[index], isSelected: isSelected),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final NavItem item;
  final bool isSelected;

  const _NavBarItem({required this.item, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final iconColor = isSelected ? Colors.white : MyColors.secondaryTextColor;

    final textColor = isSelected
        ? MyColors.primaryColor
        : MyColors.secondaryTextColor;

    return SizedBox(
      height: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
            transform: Matrix4.translationValues(0, isSelected ? -18 : 0, 0),
            width: 58,
            height: 58,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? MyColors.primaryColor : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              item.iconPath,
              width: 27,
              height: 27,
              colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
            ),
          ),

          Transform.translate(
            offset: const Offset(0, -8),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              style: TextStyle(
                fontSize: isSelected ? 14 : 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: textColor,
                fontFamily: 'Cairo',
              ),
              child: Text(item.title),
            ),
          ),

          const SizedBox(height: 9),
        ],
      ),
    );
  }
}

class NavItem {
  final String title;
  final String iconPath;

  const NavItem({required this.title, required this.iconPath});
}
