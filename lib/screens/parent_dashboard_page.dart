import 'dart:io';
import 'package:flutter/material.dart';

class ParentDashboardPage extends StatelessWidget {
  const ParentDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    final bool isTablet = width >= 700 && width < 1100;
    final bool isDesktop = width >= 1100;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!isMobile) _ParentSidebar(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ParentHeader(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(isMobile ? 8.0 : 16.0),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1200),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                          // Top Section - Medals and Report Card
                          if (isMobile)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _MedalsEarnedSection(),
                                const SizedBox(height: 12),
                                _ChildReportCard(),
                              ],
                            )
                          else if (isDesktop)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 1, child: _MedalsEarnedSection()),
                                const SizedBox(width: 16),
                                Expanded(flex: 2, child: _ChildReportCard()),
                              ],
                            )
                          else
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: _MedalsEarnedSection()),
                                const SizedBox(width: 12),
                                Expanded(child: _ChildReportCard()),
                              ],
                            ),

                          const SizedBox(height: 16),

                          // Information Cards Section
                          Container(
                            width: double.infinity,
                            alignment: Alignment.centerLeft,
                            child: Text('Overview', style: TextStyle(fontSize: isMobile ? 18 : 20, fontWeight: FontWeight.w700, color: const Color(0xFF2A2F45))),
                          ),
                          const SizedBox(height: 12),
                          
                          if (isMobile)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _InfoCard(title: 'Weekly Summary', color: const Color(0xFF6CA8FF)),
                                const SizedBox(height: 8),
                                _InfoCard(title: 'Child\'s Strengths', color: const Color(0xFF6CA8FF)),
                                const SizedBox(height: 8),
                                _InfoCard(title: 'Improvement Areas', color: const Color(0xFF6CA8FF)),
                              ],
                            )
                          else
                            LayoutBuilder(
                              builder: (context, constraints) {
                                return Wrap(
                                  spacing: 12,
                                  runSpacing: 12,
                                  alignment: WrapAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: constraints.maxWidth > 800 ? (constraints.maxWidth - 24) / 3 : (constraints.maxWidth - 12) / 2,
                                      child: _InfoCard(title: 'Weekly Summary', color: const Color(0xFF6CA8FF)),
                                    ),
                                    SizedBox(
                                      width: constraints.maxWidth > 800 ? (constraints.maxWidth - 24) / 3 : (constraints.maxWidth - 12) / 2,
                                      child: _InfoCard(title: 'Child\'s Strengths', color: const Color(0xFF6CA8FF)),
                                    ),
                                    SizedBox(
                                      width: constraints.maxWidth > 800 ? (constraints.maxWidth - 24) / 3 : constraints.maxWidth,
                                      child: _InfoCard(title: 'Improvement Areas', color: const Color(0xFF6CA8FF)),
                                    ),
                                  ],
                                );
                              },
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
      drawer: isMobile ? _ParentSidebar() : null,
    );
  }
}

class _ParentHeader extends StatelessWidget {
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

class _ParentSidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    const Color panelBlue = Color(0xFF6CA8FF);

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
                    const Text('Parent\'s Name', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    const Text('Parent', style: TextStyle(color: Colors.white, fontSize: 14)),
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
                label: 'Alerts',
                selected: false,
                onTap: () {},
              ),
              _PillItem(
                label: 'Parent\'s Groups',
                selected: false,
                onTap: () {},
              ),
              _PillItem(
                label: 'Feedback',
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

class _MedalsEarnedSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final File medalImage = File('L:/SIH/learnxplore/assets/images/parent/b5c03424556af659ef97645fdb7dd4e73faf0826.png');
    final bool isMobile = MediaQuery.of(context).size.width < 700;
    
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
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
      child: Column(
        children: [
          SizedBox(
            height: isMobile ? 60 : 80,
            child: medalImage.existsSync()
                ? Image.file(medalImage, fit: BoxFit.contain)
                : Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD700),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.emoji_events, size: isMobile ? 32 : 40, color: Colors.white),
                  ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          Text('Medals Earned', style: TextStyle(fontWeight: FontWeight.w700, fontSize: isMobile ? 16 : 18, color: Color(0xFF2A2F45))),
        ],
      ),
    );
  }
}

class _ChildReportCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 700;
    
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE1BEE7), Color(0xFFC5CAE9)],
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
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Child\'s Report Card', style: TextStyle(fontWeight: FontWeight.w700, fontSize: isMobile ? 18 : 20, color: Colors.white)),
                SizedBox(height: isMobile ? 6 : 8),
                Text('View detailed progress', style: TextStyle(fontSize: isMobile ? 14 : 16, color: Colors.white70)),
              ],
            ),
          ),
          Icon(Icons.assessment, size: isMobile ? 36 : 48, color: Colors.white70),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title; final Color color;
  const _InfoCard({required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 700;
    
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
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
          Text(title, style: TextStyle(fontWeight: FontWeight.w700, fontSize: isMobile ? 16 : 18, color: Colors.white)),
          SizedBox(height: isMobile ? 8 : 12),
          const Text('View Details', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600, fontSize: 14)),
        ],
      ),
    );
  }
}

// class _BottomNavigationBar extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 80,
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
//       ),
//     //   child: Row(
//     //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//     //     children: [
//     //       _BottomNavItem(icon: Icons.dashboard, label: 'Dashboard', isSelected: true),
//     //       _BottomNavItem(icon: Icons.notifications, label: 'Alerts', isSelected: false),
//     //       _BottomNavItem(icon: Icons.group, label: 'Groups', isSelected: false),
//     //       _BottomNavItem(icon: Icons.feedback, label: 'Feedback', isSelected: false),
//     //       _BottomNavItem(icon: Icons.settings, label: 'Settings', isSelected: false),
//     //     ],
//     //   ),
//     );
//   }
// }

class _BottomNavItem extends StatelessWidget {
  final IconData icon; final String label; final bool isSelected;
  const _BottomNavItem({required this.icon, required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: isSelected ? const Color(0xFF6CA8FF) : Colors.grey,
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isSelected ? const Color(0xFF6CA8FF) : Colors.grey,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
