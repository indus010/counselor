import 'package:flutter/material.dart';
import '../models/counselor.dart';
import '../models/session.dart';
import '../widgets/counsellor_quick_info_widget.dart';
import '../utils/responsive.dart';
import 'profile_setup_screen.dart';
import 'appointments_screen.dart';
import 'chat_session_screen.dart';
import 'audio_call_screen.dart';
import 'availability_screen.dart';
import 'client_records_screen.dart';
import 'performance_screen.dart';

class CounselorDashboard extends StatefulWidget {
  const CounselorDashboard({super.key});

  @override
  State<CounselorDashboard> createState() => _CounselorDashboardState();
}

class _CounselorDashboardState extends State<CounselorDashboard> {
  // Mock data - replace with actual API calls
  final Counselor counselor = Counselor(
    id: 'counselor_1',
    name: 'Sarah Johnson, LPC',
    email: 'sarah.johnson@counselor.com',
    specialization: 'Anxiety & Depression',
    bio: 'Licensed Professional Counselor with 10+ years of experience',
    photoUrl: null,
    certifications: [
      'Licensed Professional Counselor',
      'Certified CBT Specialist',
    ],
    isVerified: true,
    rating: 4.8,
    totalSessions: 324,
  );

  final List<Session> upcomingSessions = [
    Session(
      id: 'session_1',
      clientId: 'client_1',
      clientName: 'John Doe',
      counselorId: 'counselor_1',
      scheduledTime: DateTime.now().add(const Duration(hours: 1)),
      type: SessionType.voice,
      status: SessionStatus.scheduled,
      durationMinutes: 60,
    ),
    Session(
      id: 'session_2',
      clientId: 'client_2',
      clientName: 'Jane Smith',
      counselorId: 'counselor_1',
      scheduledTime: DateTime.now().add(const Duration(hours: 3)),
      type: SessionType.chat,
      status: SessionStatus.scheduled,
      durationMinutes: 45,
    ),
    Session(
      id: 'session_3',
      clientId: 'client_3',
      clientName: 'Mike Wilson',
      counselorId: 'counselor_1',
      scheduledTime: DateTime.now().add(const Duration(days: 1)),
      type: SessionType.chat,
      status: SessionStatus.scheduled,
      durationMinutes: 60,
    ),
  ];

  int pendingVerifications = 2;
  int queuedChats = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counselor Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Show notifications
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'profile') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ProfileSetupScreen(counselor: counselor),
                  ),
                );
              } else if (value == 'logout') {
                _handleLogout();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person_outline),
                    SizedBox(width: 8),
                    Text('Profile'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8),
                    Text('Logout'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Card
              _buildWelcomeCard(),
              const SizedBox(height: 16),

              // Client Quick Info - Appears immediately on dashboard
              CounsellorQuickInfoWidget(
                userId: 'USR-2024-1847',
                displayName: 'Emily Rodriguez',
                age: 29,
                issueReason:
                    'Feeling anxious about work-life balance and career transition',
                languagePreference: 'English',
              ),
              const SizedBox(height: 20),

              // Quick Stats
              _buildQuickStats(),
              const SizedBox(height: 20),

              // Quick Actions
              Text(
                'Quick Actions',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: Responsive.heading2(context),
                ),
              ),
              const SizedBox(height: 16),
              _buildQuickActions(),
              const SizedBox(height: 20),

              // Upcoming Sessions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Upcoming Sessions',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: Responsive.heading2(context),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AppointmentsScreen(),
                        ),
                      );
                    },
                    child: const Text('View All'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildUpcomingSessions(),
              const SizedBox(height: 20), // Bottom padding for safer scrolling
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            label: 'Clients',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            label: 'Stats',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AvailabilityScreen(),
                ),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ClientRecordsScreen(),
                ),
              );
              break;
            case 3:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PerformanceScreen(),
                ),
              );
              break;
          }
        },
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(Responsive.isMobile(context) ? 16 : 20),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: Responsive.isMobile(context) ? 30 : 35,
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.primaryContainer,
                  child: counselor.photoUrl != null
                      ? ClipOval(
                          child: Image.network(
                            counselor.photoUrl!,
                            width: Responsive.isMobile(context) ? 60 : 70,
                            height: Responsive.isMobile(context) ? 60 : 70,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Text(
                          counselor.name.substring(0, 1),
                          style: TextStyle(
                            fontSize: Responsive.isMobile(context) ? 24 : 28,
                            color: Theme.of(
                              context,
                            ).colorScheme.onPrimaryContainer,
                          ),
                        ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back,',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                          fontSize: Responsive.caption(context),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        counselor.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: Responsive.isMobile(context) ? 16 : 18,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 14, color: Colors.amber),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              '${counselor.rating} • ${counselor.totalSessions} sessions',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontSize: Responsive.caption(context),
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (counselor.isVerified) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.verified, size: 16, color: Colors.green[700]),
                    const SizedBox(width: 4),
                    Text(
                      'Verified',
                      style: TextStyle(
                        color: Colors.green[700],
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Today\'s Sessions',
            '${upcomingSessions.where((s) => s.scheduledTime.day == DateTime.now().day).length}',
            Icons.event_available,
            Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Queued Chats',
            '$queuedChats',
            Icons.chat_bubble_outline,
            Colors.purple,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Pending Tasks',
            '$pendingVerifications',
            Icons.assignment_outlined,
            Colors.orange,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: EdgeInsets.all(Responsive.isMobile(context) ? 12 : 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: color,
              size: Responsive.isMobile(context) ? 28 : 32,
            ),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: Responsive.isMobile(context) ? 20 : 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: Responsive.isMobile(context) ? 10 : 12,
                color: Colors.grey[600],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3, // Always 3 columns for mobile-first design
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: Responsive.isMobile(context) ? 0.95 : 1.1,
      children: [
        _buildActionButton(
          'Manage\nSchedule',
          Icons.calendar_month,
          Colors.blue,
          () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AvailabilityScreen(),
              ),
            );
          },
        ),
        _buildActionButton('View\nClients', Icons.people, Colors.green, () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ClientRecordsScreen(),
            ),
          );
        }),
        _buildActionButton('Block\nTime Off', Icons.event_busy, Colors.red, () {
          _showBlockTimeDialog();
        }),
        _buildActionButton('My\nProfile', Icons.person, Colors.purple, () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfileSetupScreen(counselor: counselor),
            ),
          );
        }),
        _buildActionButton('Performance', Icons.analytics, Colors.orange, () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PerformanceScreen()),
          );
        }),
        _buildActionButton('Support', Icons.help_outline, Colors.teal, () {
          // Show support dialog
        }),
      ],
    );
  }

  Widget _buildActionButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(Responsive.isMobile(context) ? 8 : 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: color,
                size: Responsive.isMobile(context) ? 28 : 32,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: Responsive.isMobile(context) ? 11 : 12,
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUpcomingSessions() {
    if (upcomingSessions.isEmpty) {
      return Card(
        child: Padding(
          padding: EdgeInsets.all(Responsive.isMobile(context) ? 24 : 32),
          child: Column(
            children: [
              Icon(Icons.event_available, size: 48, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(
                'No upcoming sessions',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: Responsive.body(context),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: upcomingSessions.take(3).map((session) {
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          elevation: 1,
          child: ListTile(
            contentPadding: EdgeInsets.all(
              Responsive.isMobile(context) ? 12 : 16,
            ),
            leading: CircleAvatar(
              radius: Responsive.isMobile(context) ? 24 : 28,
              backgroundColor: _getSessionTypeColor(
                session.type,
              ).withOpacity(0.2),
              child: Icon(
                _getSessionTypeIcon(session.type),
                color: _getSessionTypeColor(session.type),
                size: Responsive.isMobile(context) ? 20 : 24,
              ),
            ),
            title: Text(
              session.clientName,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: Responsive.body(context),
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  _formatSessionTime(session.scheduledTime),
                  style: TextStyle(fontSize: Responsive.caption(context)),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getSessionTypeColor(
                          session.type,
                        ).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        session.type.name.toUpperCase(),
                        style: TextStyle(
                          fontSize: Responsive.isMobile(context) ? 9 : 10,
                          fontWeight: FontWeight.bold,
                          color: _getSessionTypeColor(session.type),
                        ),
                      ),
                    ),
                    Text(
                      '${session.durationMinutes} min',
                      style: TextStyle(
                        fontSize: Responsive.caption(context),
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            trailing: ElevatedButton(
              onPressed: () {
                // Navigate to appropriate session screen based on type
                if (session.type == SessionType.chat) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatSessionScreen(session: session),
                    ),
                  );
                } else if (session.type == SessionType.voice) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AudioCallScreen(session: session),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text('Start'),
            ),
          ),
        );
      }).toList(),
    );
  }

  IconData _getSessionTypeIcon(SessionType type) {
    switch (type) {
      case SessionType.voice:
        return Icons.phone;
      case SessionType.chat:
        return Icons.chat;
    }
  }

  Color _getSessionTypeColor(SessionType type) {
    switch (type) {
      case SessionType.voice:
        return Colors.green;
      case SessionType.chat:
        return Colors.purple;
    }
  }

  String _formatSessionTime(DateTime time) {
    final now = DateTime.now();
    final difference = time.difference(now);

    if (difference.inMinutes < 60) {
      return 'In ${difference.inMinutes} minutes';
    } else if (difference.inHours < 24) {
      return 'In ${difference.inHours} hours';
    } else {
      return 'Tomorrow at ${time.hour}:${time.minute.toString().padLeft(2, '0')}';
    }
  }

  void _showBlockTimeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Block Time Off'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Select dates to block for PTO or unavailability.'),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // Show date picker
              },
              icon: const Icon(Icons.calendar_today),
              label: const Text('Select Dates'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // POST /api/counselor/availability/block
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Time blocked successfully')),
              );
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // POST /api/auth/logout
              Navigator.pop(context);
              // Navigate to login screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out successfully')),
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
