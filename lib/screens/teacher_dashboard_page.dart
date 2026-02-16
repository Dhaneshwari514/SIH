import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';

class TeacherDashboardPage extends StatelessWidget {
  const TeacherDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    final bool isTablet = width >= 700 && width < 1100;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!isMobile) _TeacherSidebar(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _TeacherHeader(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(isMobile ? 12.0 : 24.0),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1200),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          // Charts Section
                          if (isMobile)
                            Column(
                              children: [
                                _StudentEngagementChart(),
                                const SizedBox(height: 16),
                                _SubjectsPieChart(),
                              ],
                            )
                          else
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: _StudentEngagementChart()),
                                const SizedBox(width: 16),
                                Expanded(child: _SubjectsPieChart()),
                              ],
                            ),

                          const SizedBox(height: 24),

                          // Student Cards Section
                          Text('Student Performance', style: TextStyle(fontSize: isMobile ? 20 : 24, fontWeight: FontWeight.w700, color: const Color(0xFF2A2F45))),
                          const SizedBox(height: 16),
                          
                          if (isMobile)
                            Column(
                              children: [
                                _StudentCard(title: 'Top Performers', color: const Color(0xFFE1BEE7), count: 12),
                                const SizedBox(height: 12),
                                _StudentCard(title: 'Average Scorers', color: const Color(0xFF90CAF9), count: 18),
                                const SizedBox(height: 12),
                                _StudentCard(title: 'Weak Students', color: const Color(0xFFBBDEFB), count: 5),
                              ],
                            )
                          else if (isTablet)
                            Row(
                              children: [
                                Expanded(child: _StudentCard(title: 'Top Performers', color: const Color(0xFFE1BEE7), count: 12)),
                                const SizedBox(width: 16),
                                Expanded(child: _StudentCard(title: 'Average Scorers', color: const Color(0xFF90CAF9), count: 18)),
                                const SizedBox(width: 16),
                                Expanded(child: _StudentCard(title: 'Weak Students', color: const Color(0xFFBBDEFB), count: 5)),
                              ],
                            )
                          else
                            Row(
                              children: [
                                Expanded(child: _StudentCard(title: 'Top Performers', color: const Color(0xFFE1BEE7), count: 12)),
                                const SizedBox(width: 16),
                                Expanded(child: _StudentCard(title: 'Average Scorers', color: const Color(0xFF90CAF9), count: 18)),
                                const SizedBox(width: 16),
                                Expanded(child: _StudentCard(title: 'Weak Students', color: const Color(0xFFBBDEFB), count: 5)),
                              ],
                            ),
                            ],
                          ),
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
      drawer: isMobile ? _TeacherSidebar() : null,
    );
  }
}

class _TeacherHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    
    return Container(
      height: 64,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 24),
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
            icon: const Icon(Icons.arrow_back, color: Color(0xFF649FFF)),
            tooltip: 'Go Back',
          ),
          if (isMobile)
            IconButton(
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Icons.menu),
            ),
          const Spacer(),
          Row(
            children: [
              const Icon(Icons.school_rounded, color: Color(0xFF649FFF)),
              const SizedBox(width: 8),
              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'Learn',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF649FFF),
                      ),
                    ),
                    TextSpan(
                      text: 'Xplore',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF9C27B0),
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

class _TeacherSidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    const Color panelBlue = Color(0xFF649FFF);

    return Container(
      width: isMobile ? double.infinity : 280,
      decoration: BoxDecoration(
        color: panelBlue,
        borderRadius: isMobile ? null : const BorderRadius.only(topRight: Radius.circular(16), bottomRight: Radius.circular(16)),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(isMobile ? 20 : 24, isMobile ? 20 : 24, isMobile ? 20 : 24, isMobile ? 20 : 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Close button for mobile drawer
              if (isMobile)
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close, color: Colors.white),
                    ),
                  ],
                ),
              // Profile
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: const [BoxShadow(color: Color(0x1F000000), blurRadius: 12, offset: Offset(0, 6))],
                      ),
                      child: CircleAvatar(
                        radius: isMobile ? 40 : 48,
                        backgroundImage: FileImage(File('L:/SIH/learnxplore/assets/images/avatar.png')),
                        backgroundColor: const Color(0xFFF1F5F9),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text('Teacher\'s Name', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    const Text('Teacher', style: TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Nav items
              _PillItem(
                label: 'Dashboard',
                selected: true,
                onTap: () {},
              ),
              _PillItem(
                label: 'Class View',
                selected: false,
                onTap: () {},
              ),
              _PillItem(
                label: 'Student Detail Page',
                selected: false,
                onTap: () {},
              ),
              _PillItem(
                label: 'Content Manager',
                selected: false,
                onTap: () {},
              ),
              _PillItem(
                label: 'Groups',
                selected: false,
                onTap: () {},
              ),
              _PillItem(
                label: 'Settings',
                selected: false,
                onTap: () {},
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

}

class _PillItem extends StatelessWidget {
  final String label; final bool selected; final VoidCallback onTap;
  const _PillItem({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? const Color(0xFF3B64E6) : Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _StudentEngagementChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final File chartFile = File('L:/SIH/learnxplore/assets/images/student_dashboard/Group 6.png');
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 20,
            offset: Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
        border: Border.all(color: const Color(0xFFF0F4FF), width: 1),
      ),
      child: SizedBox(
        height: 200,
        child: chartFile.existsSync()
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(chartFile, fit: BoxFit.contain),
              )
            : Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7FB),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE7EAF3)),
                ),
                child: const Center(
                  child: Text('Chart Placeholder', style: TextStyle(color: Colors.black54)),
                ),
              ),
      ),
    );
  }
}

class _SubjectsPieChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final File chartFile = File('L:/SIH/learnxplore/assets/images/teacher/Group 12.png');
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 20,
            offset: Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
        border: Border.all(color: const Color(0xFFF0F4FF), width: 1),
      ),
      child: SizedBox(
        height: 200,
        child: chartFile.existsSync()
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(chartFile, fit: BoxFit.contain),
              )
            : Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7FB),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE7EAF3)),
                ),
                child: const Center(
                  child: Text('Pie Chart Placeholder', style: TextStyle(color: Colors.black54)),
                ),
              ),
      ),
    );
  }
}

class _StudentCard extends StatelessWidget {
  final String title; final Color color; final int count;
  const _StudentCard({required this.title, required this.color, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, color.withOpacity(0.8)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 20,
            offset: Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: Colors.white)),
          const SizedBox(height: 12),
          Text('$count Students', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
          const SizedBox(height: 8),
          const Text('View Details', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600, fontSize: 14)),
        ],
      ),
    );
  }
}