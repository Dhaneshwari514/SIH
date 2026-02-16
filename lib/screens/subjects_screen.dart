import 'dart:io';
import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> subjects = [
      'Maths', 'Social Studies', 'Art', 'Sports', 'Music', 'Languages',
    ];
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    final int columns = width >= 1100 ? 3 : width >= 700 ? 2 : 1;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 12.0 : 24.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Subjects', style: TextStyle(fontSize: isMobile ? 24 : 32, fontWeight: FontWeight.w800, color: const Color(0xFF2A2F45))),
            const SizedBox(height: 16),
            _SubjectsBanner(),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                final double gap = 16;
                final double itemWidth = (constraints.maxWidth - (columns - 1) * gap) / columns;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: List.generate(subjects.length, (i) => _ImageSubjectCard(
                    title: subjects[i],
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

class _SubjectsBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Reuse classes banner asset if a subjects-specific banner is not provided
    final File banner = File('L:/SIH/learnxplore/assets/images/subject/banner.png');
    return Container(
      height: MediaQuery.of(context).size.width < 700 ? 140 : 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 16, offset: Offset(0, 8))],
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF649FFF), Color(0xFF92C1F0), Color(0xFF649FFF)],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (banner.existsSync()) Image.file(banner, fit: BoxFit.cover),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0x99649FFF), Color(0x9992C1F0), Color(0x99649FFF)],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Science',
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

class _ImageSubjectCard extends StatelessWidget {
  final String title; final double width; final int imageIndex;
  const _ImageSubjectCard({required this.title, required this.width, required this.imageIndex});

  @override
  Widget build(BuildContext context) {
    final List<String> sources = [
      'L:/SIH/learnxplore/assets/images/subject/Rectangle 11 (5).png',
      'L:/SIH/learnxplore/assets/images/subject/Rectangle 12 (2).png',
      'L:/SIH/learnxplore/assets/images/subject/Rectangle 11 (4).png',
      'L:/SIH/learnxplore/assets/images/subject/Rectangle 12 (3).png',
      'L:/SIH/learnxplore/assets/images/subject/Rectangle 11 (7).png',
      'L:/SIH/learnxplore/assets/images/subject/Rectangle 11 (6).png',
    ];
    final File img = File(sources[imageIndex % sources.length]);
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
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QuizScreen(subject: title),
              ),
            );
          },
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (img.existsSync()) 
                Image.file(img, fit: BoxFit.cover)
              else
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF649FFF), Color(0xFF8AC6FF)],
                    ),
                  ),
                ),
              Container(color: const Color(0x99649FFF)),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    title,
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


