import 'package:flutter/material.dart';

class DropdownAcademicYear extends StatelessWidget {
  final List<String> years;
  final String selectedYear;
  final ValueChanged<String?> onChanged;

  const DropdownAcademicYear({
    super.key,
    required this.years,
    required this.selectedYear,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: selectedYear,
      items: years.map((year) => DropdownMenuItem(value: year, child: Text(year))).toList(),
      onChanged: onChanged,
    );
  }
}
