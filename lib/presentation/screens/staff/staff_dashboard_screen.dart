import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class StaffDashboardScreen extends StatelessWidget {
  const StaffDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Card
          Card(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryBlue, AppTheme.secondaryBlue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Staff Dashboard',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Manage your classes and students efficiently',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Stats Grid
          isWeb
              ? _buildWebStatsGrid(context)
              : _buildMobileStatsGrid(context),
          const SizedBox(height: 24),
          // Quick Actions
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          isWeb
              ? _buildWebQuickActions(context)
              : _buildMobileQuickActions(context),
          const SizedBox(height: 24),
          // Recent Activity
          Text(
            'Recent Activity',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          _buildActivityList(context),
        ],
      ),
    );
  }

  Widget _buildWebStatsGrid(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            'Total Students',
            '245',
            Icons.people,
            AppTheme.primaryBlue,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            context,
            'Active Courses',
            '8',
            Icons.book,
            AppTheme.secondaryBlue,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            context,
            'Pending Grading',
            '32',
            Icons.assignment,
            AppTheme.accentGold,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            context,
            'Upcoming Classes',
            '5',
            Icons.event,
            AppTheme.successGreen,
          ),
        ),
      ],
    );
  }

  Widget _buildMobileStatsGrid(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context,
                'Total Students',
                '245',
                Icons.people,
                AppTheme.primaryBlue,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                context,
                'Active Courses',
                '8',
                Icons.book,
                AppTheme.secondaryBlue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context,
                'Pending Grading',
                '32',
                Icons.assignment,
                AppTheme.accentGold,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                context,
                'Upcoming Classes',
                '5',
                Icons.event,
                AppTheme.successGreen,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: color, size: 32),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWebQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildActionCard(context, 'Grade Assignments', Icons.grade, AppTheme.primaryBlue)),
        const SizedBox(width: 16),
        Expanded(child: _buildActionCard(context, 'Add Student', Icons.person_add, AppTheme.successGreen)),
        const SizedBox(width: 16),
        Expanded(child: _buildActionCard(context, 'Create Course', Icons.add_circle, AppTheme.secondaryBlue)),
        const SizedBox(width: 16),
        Expanded(child: _buildActionCard(context, 'View Reports', Icons.assessment, AppTheme.accentGold)),
      ],
    );
  }

  Widget _buildMobileQuickActions(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildActionCard(context, 'Grade Assignments', Icons.grade, AppTheme.primaryBlue)),
            const SizedBox(width: 16),
            Expanded(child: _buildActionCard(context, 'Add Student', Icons.person_add, AppTheme.successGreen)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildActionCard(context, 'Create Course', Icons.add_circle, AppTheme.secondaryBlue)),
            const SizedBox(width: 16),
            Expanded(child: _buildActionCard(context, 'View Reports', Icons.assessment, AppTheme.accentGold)),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityList(BuildContext context) {
    final activities = [
      {
        'title': 'Graded Math Assignment',
        'subtitle': '25 submissions graded',
        'icon': Icons.assignment_turned_in,
        'color': AppTheme.successGreen,
      },
      {
        'title': 'New Student Enrolled',
        'subtitle': 'John Doe joined Physics 201',
        'icon': Icons.person_add,
        'color': AppTheme.primaryBlue,
      },
      {
        'title': 'Course Updated',
        'subtitle': 'Chemistry 101 syllabus updated',
        'icon': Icons.update,
        'color': AppTheme.secondaryBlue,
      },
    ];

    return Column(
      children: activities.map((activity) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: (activity['color'] as Color).withOpacity(0.1),
              child: Icon(
                activity['icon'] as IconData,
                color: activity['color'] as Color,
              ),
            ),
            title: Text(activity['title'] as String),
            subtitle: Text(activity['subtitle'] as String),
            trailing: const Icon(Icons.chevron_right),
          ),
        );
      }).toList(),
    );
  }
}

