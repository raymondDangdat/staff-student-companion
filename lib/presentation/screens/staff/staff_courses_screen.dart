import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class StaffCoursesScreen extends StatelessWidget {
  const StaffCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;
    final courses = [
      {
        'code': 'MATH101',
        'name': 'Calculus I',
        'students': '45',
        'schedule': 'Mon, Wed, Fri 10:00 AM',
        'status': 'Active',
        'color': AppTheme.primaryBlue,
      },
      {
        'code': 'PHYS201',
        'name': 'Physics II',
        'students': '32',
        'schedule': 'Tue, Thu 2:00 PM',
        'status': 'Active',
        'color': AppTheme.secondaryBlue,
      },
      {
        'code': 'CHEM101',
        'name': 'General Chemistry',
        'students': '38',
        'schedule': 'Mon, Wed 3:00 PM',
        'status': 'Active',
        'color': AppTheme.accentGold,
      },
      {
        'code': 'CS301',
        'name': 'Data Structures',
        'students': '28',
        'schedule': 'Tue, Thu, Fri 11:00 AM',
        'status': 'Active',
        'color': AppTheme.successGreen,
      },
    ];

    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'My Courses',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('Create Course'),
              ),
            ],
          ),
        ),
        // Courses Grid/List
        Expanded(
          child: isWeb
              ? _buildWebGrid(context, courses)
              : _buildMobileList(context, courses),
        ),
      ],
    );
  }

  Widget _buildWebGrid(BuildContext context, List<Map<String, dynamic>> courses) {
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        return _buildCourseCard(context, courses[index]);
      },
    );
  }

  Widget _buildMobileList(BuildContext context, List<Map<String, dynamic>> courses) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        return _buildCourseCard(context, courses[index]);
      },
    );
  }

  Widget _buildCourseCard(BuildContext context, Map<String, dynamic> course) {
    return Card(
      child: InkWell(
        onTap: () {},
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
                    Icons.people_outline,
                    size: 18,
                    color: AppTheme.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${course['students']} students',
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
                  Expanded(
                    child: Text(
                      course['schedule'] as String,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Chip(
                    label: Text(course['status'] as String),
                    backgroundColor: AppTheme.lightBlue,
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

