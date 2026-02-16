import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/dashboard_screen.dart';
import 'screens/classes_screen.dart';
import 'screens/subjects_screen.dart';
import 'screens/progress_report_screen.dart';
import 'screens/report_card_screen.dart';
import 'widgets/app_layout.dart';
import 'screens/auth_screen.dart';
import 'screens/teacher_dashboard_page.dart';
import 'screens/parent_dashboard_page.dart';
import 'screens/welcome_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/student_uploads_screen.dart';

void main() {
  runApp(const LearnXploreApp());
}

class LearnXploreApp extends StatelessWidget {
  const LearnXploreApp({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFF4F46E5);
    final Color surfaceColor = const Color(0xFFF7F7FB);

    return MaterialApp(
      title: 'LearnXplore',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          primary: primaryColor,
          surface: surfaceColor,
        ),
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: surfaceColor,
        useMaterial3: true,
      ),
    initialRoute: '/welcome',
      routes: {
        '/welcome': (context) => const WelcomeScreen(),
        '/auth': (context) => const AuthScreen(),
        '/dashboard': (context) => const AppLayout(child: DashboardScreen()),
        '/classes': (context) => const AppLayout(child: ClassesScreen()),
        '/subjects': (context) => const AppLayout(child: SubjectsScreen()),
        '/progress': (context) => const AppLayout(child: ProgressReportScreen()),
        '/report-card': (context) => const AppLayout(child: ReportCardScreen()),
        '/quests': (context) => const AppLayout(child: _PlaceholderPage(title: 'Quests & Games')),
  '/groups': (context) => const AppLayout(child: _PlaceholderPage(title: 'Groups')),
    '/student_uploads': (context) => AppLayout(child: StudentUploadsScreen()),
  '/settings': (context) => const AppLayout(child: _PlaceholderPage(title: 'Settings')),
  '/profile': (context) => const AppLayout(child: ProfileScreen()),
  '/teacher': (context) => const TeacherDashboardPage(),
  '/parent': (context) => const ParentDashboardPage(),
      },
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (_) => const AppLayout(child: DashboardScreen()),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title});
  @override
  Widget build(BuildContext context) {
    if (title == 'Settings') {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.of(context).pushNamedAndRemoveUntil('/auth', (route) => false);
              },
              child: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ),
          ],
        ),
      );
    }
    return Center(
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}

class TeacherPage extends StatelessWidget {
  const TeacherPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: Center(
        child: Text('Teacher Page', style: Theme.of(context).textTheme.titleLarge),
      ),
    );
  }
}

class ParentPage extends StatelessWidget {
  const ParentPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: Center(
        child: Text('Parent Page', style: Theme.of(context).textTheme.titleLarge),
      ),
    );
  }
}
