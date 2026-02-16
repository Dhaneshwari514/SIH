import 'package:flutter/material.dart';

class TopHeader extends StatelessWidget {
  const TopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool compact = width < 700;
    final bool isSmallScreen = width < 480;

    return Container(
      height: isSmallScreen ? 56 : 64,
      padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 8 : (compact ? 12 : 24)),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              } else {
                Navigator.of(context).pushReplacementNamed('/auth');
              }
            },
            icon: Icon(Icons.arrow_back, color: const Color(0xFF649FFF), size: isSmallScreen ? 20 : 24),
            tooltip: 'Go Back',
            padding: isSmallScreen ? const EdgeInsets.all(4) : const EdgeInsets.all(8),
            constraints: isSmallScreen ? const BoxConstraints(minWidth: 32, minHeight: 32) : null,
          ),
          if (compact)
            IconButton(
              onPressed: () => Scaffold.maybeOf(context)?.openDrawer(),
              icon: Icon(Icons.menu, size: isSmallScreen ? 20 : 24),
              tooltip: 'Menu',
              padding: isSmallScreen ? const EdgeInsets.all(4) : const EdgeInsets.all(8),
              constraints: isSmallScreen ? const BoxConstraints(minWidth: 32, minHeight: 32) : null,
            ),
          const Spacer(),
          Row(
            children: [
              Icon(Icons.school_rounded, color: const Color(0xFF4F46E5), size: isSmallScreen ? 16 : 20),
              SizedBox(width: isSmallScreen ? 4 : 8),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Learn',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 14 : 18,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF649FFF),
                      ),
                    ),
                    TextSpan(
                      text: 'Xplore',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 14 : 18,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF9C27B0),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


