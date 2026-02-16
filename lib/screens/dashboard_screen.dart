import 'dart:io';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    final bool isTablet = width >= 700 && width < 1100;
    final bool stackVertical = isMobile || isTablet;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 12.0 : 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gamified header
          Row(
            children: [
              Text('Level 1', style: TextStyle(fontSize: isMobile ? 20 : 24, fontWeight: FontWeight.w800)),
              const SizedBox(width: 12),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: 0.25,
                    minHeight: isMobile ? 6 : 8,
                    backgroundColor: const Color(0xFFE5ECFF),
                    valueColor: const AlwaysStoppedAnimation(Color(0xFF6CA8FF)),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Text('Points : 50', style: TextStyle(fontWeight: FontWeight.w700, fontSize: isMobile ? 12 : 14)),
            ],
          ),

          const SizedBox(height: 16),

          // Main content is scrollable on small screens
          Expanded(
            child: SingleChildScrollView(
              child: stackVertical
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _ContinueLearningCard(),
                        const SizedBox(height: 16),
                        _BottomRow(isHorizontal: false),
                        const SizedBox(height: 16),
                        _RightChartPanel(height: 360),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 7,
                          child: Column(
                            children: [
                              _ContinueLearningCard(),
                              SizedBox(height: 16),
                              _BottomRow(isHorizontal: true),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(flex: 5, child: _RightChartPanel()),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

// _TopRow removed in favor of direct layout above for better control

class _ContinueLearningCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Use the provided background image for the continue card
    final File imageFile = File('L:/SIH/learnxplore/assets/images/student_dashboard/Group 8.png');
    return Container(
      height: MediaQuery.of(context).size.width < 700 ? 150 : 190,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 8))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imageFile.existsSync())
              Center(
                child: Image.file(
                  imageFile,
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: double.infinity,
                ),
              )
            else
              Container(color: const Color(0xFF5671C2)),
          ],
        ),
      ),
    );
  }
}

class _BottomRow extends StatelessWidget {
  final bool isHorizontal;
  const _BottomRow({required this.isHorizontal});
  @override
  Widget build(BuildContext context) {
    if (isHorizontal) {
      return Row(
        children: const [
          Expanded(child: _BigActionButton(label: 'Quests', color: Color(0xFF6CA8FF))),
          SizedBox(width: 16),
          Expanded(child: _BigActionButton(label: 'Leaderboard', color: Color(0xFF6CA8FF))),
        ],
      );
    }
    // Vertical layout: avoid Expanded inside scrollables
    return Column(
      children: const [
        _BigActionButton(label: 'Quests', color: Color(0xFF6CA8FF)),
        SizedBox(height: 16),
        _BigActionButton(label: 'Leaderboard', color: Color(0xFF6CA8FF)),
      ],
    );
  }
}

class _BigActionButton extends StatelessWidget {
  final String label; final Color color;
  const _BigActionButton({required this.label, required this.color});
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isSmallScreen = width < 480;
    
    return Container(
      height: isSmallScreen ? 100 : 120,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(isSmallScreen ? 12 : 16),
        boxShadow: [BoxShadow(color: const Color(0x14000000), blurRadius: isSmallScreen ? 12 : 16, offset: const Offset(0, 8))],
      ),
      child: Center(
        child: Text(label, style: TextStyle(color: Colors.white, fontSize: isSmallScreen ? 20 : 24, fontWeight: FontWeight.w800)),
      ),
    );
  }
}

class _RightChartPanel extends StatelessWidget {
  final double? height;
  const _RightChartPanel({this.height});
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    final File chartFile = File('L:/SIH/learnxplore/assets/images/student_dashboard/Group 6.png');
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 14, offset: Offset(0, 8))],
        border: Border.all(color: const Color(0xFFE6EAF2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Subject Distribution', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          SizedBox(
            height: isMobile ? 260 : (height ?? 420),
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: chartFile.existsSync()
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(chartFile, fit: BoxFit.contain),
                      )
                    : CustomPaint(painter: _PiePainter()),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _PiePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final double start = -90.0;
    final List<_Slice> slices = [
      _Slice(0.25, const Color(0xFF7DA4FF), 'Languages'),
      _Slice(0.18, const Color(0xFF9B8CFF), 'Social'),
      _Slice(0.17, const Color(0xFF5EB1F3), 'Art & Sports'),
      _Slice(0.20, const Color(0xFFA5B4FC), 'Science'),
      _Slice(0.20, const Color(0xFF93C5FD), 'Maths'),
    ];
    double angle = start;
    final Paint paint = Paint()..style = PaintingStyle.fill;
    for (final s in slices) {
      paint.color = s.color;
      final sweep = 360 * s.fraction;
      canvas.drawArc(rect.deflate(4), radians(angle), radians(sweep), true, paint);
      angle += sweep;
    }
  }

  double radians(double deg) => deg * 3.1415926535 / 180.0;

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Slice {
  final double fraction; final Color color; final String label;
  _Slice(this.fraction, this.color, this.label);
}


