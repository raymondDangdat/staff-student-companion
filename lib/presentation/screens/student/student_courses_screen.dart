import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class StudentCoursesScreen extends StatelessWidget {
  const StudentCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = [
      {
        'code': 'MATH101',
        'name': 'Calculus I',
        'instructor': 'Dr. Smith',
        'schedule': 'Mon, Wed, Fri 10:00 AM',
        'color': AppTheme.primaryBlue,
      },
      {
        'code': 'PHYS201',
        'name': 'Physics II',
        'instructor': 'Prof. Johnson',
        'schedule': 'Tue, Thu 2:00 PM',
        'color': AppTheme.secondaryBlue,
      },
      {
        'code': 'ENG102',
        'name': 'English Composition',
        'instructor': 'Dr. Williams',
        'schedule': 'Mon, Wed 1:00 PM',
        'color': AppTheme.accentGold,
      },
      {
        'code': 'CS301',
        'name': 'Data Structures',
        'instructor': 'Prof. Brown',
        'schedule': 'Tue, Thu, Fri 11:00 AM',
        'color': AppTheme.successGreen,
      },
      {
        'code': 'CHEM101',
        'name': 'General Chemistry',
        'instructor': 'Dr. Davis',
        'schedule': 'Mon, Wed 3:00 PM',
        'color': AppTheme.warningOrange,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: InkWell(
            onTap: () {
              // Navigate to course details
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 48,
                        decoration: BoxDecoration(
                          color: course['color'] as Color,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              course['code'] as String,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              course['name'] as String,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Divider(color: Colors.grey.shade200),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 18,
                        color: AppTheme.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        course['instructor'] as String,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.schedule_outlined,
                        size: 18,
                        color: AppTheme.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        course['schedule'] as String,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

