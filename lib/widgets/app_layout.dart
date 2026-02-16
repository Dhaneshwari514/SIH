import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'sidebar.dart';
import 'top_header.dart';

class AppLayout extends StatelessWidget {
  final Widget child;
  const AppLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isWide = width >= 1000;
    final bool isSmallScreen = width < 480;
    
    return Scaffold(
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isWide) const Sidebar(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const TopHeader(),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(isSmallScreen ? 8.0 : (isWide ? 24.0 : 12.0)),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(isSmallScreen ? 8 : (isWide ? 16 : 10)),
                        child: Container(
                          color: Colors.white,
                          child: child,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      drawer: isWide ? null : const Drawer(
        child: SafeArea(child: Sidebar()),
      ),
    );
  }
}

