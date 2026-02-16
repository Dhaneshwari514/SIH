import 'dart:io';
import 'package:flutter/material.dart';

class ClassesScreen extends StatelessWidget {
  const ClassesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    final int columns = width >= 1100 ? 3 : width >= 700 ? 2 : 1;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 12.0 : 24.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Classes', style: TextStyle(fontSize: isMobile ? 24 : 32, fontWeight: FontWeight.w800, color: const Color(0xFF2A2F45))),
            const SizedBox(height: 16),

            // Banner
            _ClassesBanner(),
            const SizedBox(height: 20),

            // Grid of classes
            LayoutBuilder(
              builder: (context, constraints) {
                final double gap = 16;
                final double itemWidth = (constraints.maxWidth - (columns - 1) * gap) / columns;
                final classes = [7,8,9,10,11,12];
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: List.generate(classes.length, (i) => _ImageClassCard(
                    classNumber: classes[i],
                    width: itemWidth,
                    imageIndex: i,
                  )),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ClassesBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final File banner = File('L:/SIH/learnxplore/assets/images/classes/banner.png');
    return Container(
      height: MediaQuery.of(context).size.width < 700 ? 140 : 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 16, offset: Offset(0, 8))],
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF649FFF), Color(0xFF8AC6FF)],
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (banner.existsSync()) Image.file(banner, fit: BoxFit.cover),
          Container(color: const Color(0x66334FC1)),
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Currently Enrolled In – Class: 6',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: MediaQuery.of(context).size.width < 700 ? 18 : 26,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _ImageClassCard extends StatelessWidget {
  final int classNumber; final double width; final int imageIndex;
  const _ImageClassCard({required this.classNumber, required this.width, required this.imageIndex});

  @override
  Widget build(BuildContext context) {
    final List<String> sources = [
      'L:/SIH/learnxplore/assets/images/classes/Rectangle 11 (2).png',
      'L:/SIH/learnxplore/assets/images/classes/Rectangle 11 (3).png',
      'L:/SIH/learnxplore/assets/images/classes/Rectangle 12 (1).png',
      'L:/SIH/learnxplore/assets/images/classes/Rectangle 12.png',
    ];
    final String chosen = sources[imageIndex % sources.length];
    final File img = File(chosen);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: width,
        height: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 6))],
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {},
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (img.existsSync()) Image.file(img, fit: BoxFit.cover) else Container(color: const Color(0xFF8AC6FF)),
              Container(color: const Color(0x99649FFF)),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    'Class: $classNumber',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}


