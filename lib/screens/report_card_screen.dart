import 'package:flutter/material.dart';

class ReportCardScreen extends StatelessWidget {
  const ReportCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = [
      ['Mathematics', 'A', '95'],
      ['Physics', 'B+', '88'],
      ['Chemistry', 'A-', '90'],
      ['Biology', 'A', '93'],
      ['English', 'A-', '91'],
    ];

    final double width = MediaQuery.of(context).size.width;
    final bool compact = width < 700;
    return Padding(
      padding: EdgeInsets.all(compact ? 12.0 : 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Report Card', style: TextStyle(fontSize: compact ? 20 : 24, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Subject')),
                    DataColumn(label: Text('Grade')),
                    DataColumn(label: Text('Score')),
                  ],
                  rows: rows
                      .map((r) => DataRow(cells: [
                            DataCell(Text(r[0])),
                            DataCell(Text(r[1])),
                            DataCell(Text(r[2])),
                          ]))
                      .toList(),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}


