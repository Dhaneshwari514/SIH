import 'package:flutter/material.dart';
import 'dart:io';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final String current = ModalRoute.of(context)?.settings.name ?? '';
    final double width = MediaQuery.of(context).size.width;
    final bool compact = width < 1000;
    final bool isSmallScreen = width < 480;
    const Color panelBlue = Color(0xFF6CA8FF);

    return Container(
      width: isSmallScreen ? 240 : (compact ? 260 : 280),
      decoration: BoxDecoration(
        color: panelBlue,
        borderRadius: BorderRadius.circular(isSmallScreen ? 12 : 16),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            isSmallScreen ? 12 : (compact ? 16 : 20), 
            isSmallScreen ? 12 : (compact ? 16 : 24), 
            isSmallScreen ? 12 : (compact ? 16 : 20), 
            isSmallScreen ? 12 : (compact ? 16 : 20)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Profile
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(isSmallScreen ? 3 : 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: const [BoxShadow(color: Color(0x1F000000), blurRadius: 12, offset: Offset(0, 6))],
                      ),
                      child: CircleAvatar(
                        radius: isSmallScreen ? 32 : (compact ? 40 : 48),
                        backgroundImage: FileImage(File('L:/SIH/learnxplore/assets/images/avatar.png')),
                        backgroundColor: const Color(0xFFF1F5F9),
                      ),
                    ),
                    SizedBox(height: isSmallScreen ? 10 : 14),
                    Text(
                      "User's Name", 
                      style: TextStyle(
                        color: Colors.white, 
                        fontSize: isSmallScreen ? 16 : 20, 
                        fontWeight: FontWeight.w800
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: isSmallScreen ? 4 : 6),
                    Text(
                      "User's Role", 
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: isSmallScreen ? 12 : 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: isSmallScreen ? 6 : 8),
                    InkWell(
                      onTap: () => _go(context, '/profile'),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isSmallScreen ? 10 : 12, 
                          vertical: isSmallScreen ? 3 : 4
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'View Profile',
                          style: TextStyle(color: Colors.white, fontSize: isSmallScreen ? 10 : 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: isSmallScreen ? 14 : 18),

              // Nav items
              _PillItem(
                label: 'Dashboard',
                selected: current == '/dashboard',
                onTap: () => _go(context, '/dashboard'),
              ),
              // _PillItem(
              //   label: 'Profile',
              //   selected: current == '/profile',
              //   onTap: () => _go(context, '/profile'),
              // ),
              _PillItem(
                label: 'Classes',
                selected: current == '/classes',
                onTap: () => _go(context, '/classes'),
              ),
              _PillItem(
                label: 'Subjects',
                selected: current == '/subjects',
                onTap: () => _go(context, '/subjects'),
              ),
              _PillItem(
                label: 'Quests & Games',
                selected: current == '/quests',
                onTap: () => _go(context, '/quests'),
              ),
              _PillItem(
                label: 'Progress Report',
                selected: current == '/progress',
                onTap: () => _go(context, '/progress'),
              ),
              // _PillItem(
              //   label: 'Groups',
              //   selected: current == '/groups',
              //   onTap: () => _go(context, '/groups'),
              // ),

              _PillItem(
                label: 'Uploads',
                selected: current == '/student_uploads',
                onTap: () => _go(context, '/student_uploads'),
              ),

              const Spacer(),

              // Settings at bottom
              _PillItem(
                label: 'Settings',
                selected: current == '/settings',
                onTap: () => _go(context, '/settings'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _go(BuildContext context, String route) {
    if (ModalRoute.of(context)?.settings.name == route) {
      final ScaffoldState? scaffold = Scaffold.maybeOf(context);
      if (scaffold?.isDrawerOpen == true) Navigator.of(context).pop();
      return;
    }
    final ScaffoldState? scaffold = Scaffold.maybeOf(context);
    if (scaffold?.isDrawerOpen == true) {
      Navigator.of(context).pop();
    }
    Navigator.of(context).pushNamed(route);
  }
}

class _PillItem extends StatelessWidget {
  final String label; final bool selected; final VoidCallback onTap;
  const _PillItem({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool isSmallScreen = MediaQuery.of(context).size.width < 480;
    
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 4.0 : 6.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(isSmallScreen ? 12 : 14),
        onTap: onTap,
        child: Container(
          height: isSmallScreen ? 38 : 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(isSmallScreen ? 12 : 14),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? const Color(0xFF3B64E6) : Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: isSmallScreen ? 13 : 14,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}


