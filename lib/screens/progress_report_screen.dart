import 'package:flutter/material.dart';

class ProgressReportScreen extends StatelessWidget {
  const ProgressReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool compact = width < 900;
    return Padding(
      padding: EdgeInsets.all(compact ? 12.0 : 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Progress Report', style: TextStyle(fontSize: compact ? 20 : 24, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          Expanded(
            child: compact
                ? Column(
                    children: const [
                      Expanded(
                        child: _CardPanel(
                          title: 'Overall Performance',
                          child: _PlaceholderBox(label: 'Line Chart Placeholder'),
                        ),
                      ),
                      SizedBox(height: 12),
                      Expanded(
                        child: _CardPanel(
                          title: 'Subject-wise Breakdown',
                          child: _PlaceholderBox(label: 'Bar Chart Placeholder'),
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: const [
                      Expanded(
                        child: _CardPanel(
                          title: 'Overall Performance',
                          child: _PlaceholderBox(label: 'Line Chart Placeholder'),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: _CardPanel(
                          title: 'Subject-wise Breakdown',
                          child: _PlaceholderBox(label: 'Bar Chart Placeholder'),
                        ),
                      ),
                    ],
                  ),
          )
        ],
      ),
    );
  }
}

class _CardPanel extends StatelessWidget {
  final String title; final Widget child;
  const _CardPanel({required this.title, required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _PlaceholderBox extends StatelessWidget {
  final String label;
  const _PlaceholderBox({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Center(child: Text(label, style: TextStyle(color: Colors.black.withOpacity(0.5)))),
    );
  }
}


