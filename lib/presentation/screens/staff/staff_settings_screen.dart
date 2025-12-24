import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/models/user_type.dart';

class StaffSettingsScreen extends ConsumerWidget {
  const StaffSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;
    final isWeb = MediaQuery.of(context).size.width > 600;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isWeb ? 32.0 : 16.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              // Profile Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: isWeb ? 40 : 32,
                        backgroundColor: AppTheme.primaryBlue,
                        child: Text(
                          user?.name.substring(0, 1).toUpperCase() ?? 'S',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isWeb ? 28 : 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.name ?? 'Staff Member',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              user?.email ?? '',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 4),
                            Chip(
                              label: Text(
                                user?.userType.displayName ?? 'Staff',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                              backgroundColor: AppTheme.primaryBlue,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Settings Options
              _buildSettingsSection(
                context,
                'Account',
                [
                  _buildSettingsTile(
                    context,
                    'Edit Profile',
                    Icons.person_outline,
                    () {},
                  ),
                  _buildSettingsTile(
                    context,
                    'Change Password',
                    Icons.lock_outline,
                    () {},
                  ),
                  _buildSettingsTile(
                    context,
                    'Notifications',
                    Icons.notifications_outlined,
                    () {},
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSettingsSection(
                context,
                'Course Management',
                [
                  _buildSettingsTile(
                    context,
                    'Course Templates',
                    Icons.description_outlined,
                    () {},
                  ),
                  _buildSettingsTile(
                    context,
                    'Grading Settings',
                    Icons.grade_outlined,
                    () {},
                  ),
                  _buildSettingsTile(
                    context,
                    'Attendance Settings',
                    Icons.event_note_outlined,
                    () {},
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSettingsSection(
                context,
                'Preferences',
                [
                  _buildSettingsTile(
                    context,
                    'Theme',
                    Icons.palette_outlined,
                    () {},
                  ),
                  _buildSettingsTile(
                    context,
                    'Language',
                    Icons.language_outlined,
                    () {},
                  ),
                  _buildSettingsTile(
                    context,
                    'Export Data',
                    Icons.download_outlined,
                    () {},
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSettingsSection(
                context,
                'About',
                [
                  _buildSettingsTile(
                    context,
                    'Help & Support',
                    Icons.help_outline,
                    () {},
                  ),
                  _buildSettingsTile(
                    context,
                    'Privacy Policy',
                    Icons.privacy_tip_outlined,
                    () {},
                  ),
                  _buildSettingsTile(
                    context,
                    'Terms of Service',
                    Icons.description_outlined,
                    () {},
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // Logout Button
              SizedBox(
                width: isWeb ? 400 : double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ref.read(authProvider.notifier).logout();
                    context.go('/login');
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.errorRed,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsSection(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        Card(
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildSettingsTile(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryBlue),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

