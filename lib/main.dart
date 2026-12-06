import 'package:flutter/material.dart';
import 'models/dashboard_data.dart';
import 'widgets/stat_card.dart';
import 'widgets/quick_action_card.dart';
import 'widgets/activity_tile.dart';
import 'widgets/course_card.dart';

void main() {
  runApp(const StudentDashboardApp());
}

class StudentDashboardApp extends StatelessWidget {
  const StudentDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern Student Dashboard',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        fontFamily: 'Roboto',
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. HEADER SECTION
              _buildHeader(),
              const SizedBox(height: 24),

              // 2. OVERVIEW (STATISTICS ROW)
              const Text(
                'Overview',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2235),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  StatCard(stat: dashboardStats[0]),
                  const SizedBox(width: 10),
                  StatCard(stat: dashboardStats[1]),
                  const SizedBox(width: 10),
                  StatCard(stat: dashboardStats[2]),
                  const SizedBox(width: 10),
                  StatCard(stat: dashboardStats[3]),
                ],
              ),
              const SizedBox(height: 24),

              // 3. QUICK ACTIONS GRID (2x2)
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2235),
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.25,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: quickActions
                    .map((action) => QuickActionCard(action: action))
                    .toList(),
              ),
              const SizedBox(height: 24),

              // 4. RECENT ACTIVITY LIST
              const Text(
                'Recent Activity',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2235),
                ),
              ),
              const SizedBox(height: 12),
              ListView.builder(
                itemCount: recentActivities.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return ActivityTile(activity: recentActivities[index]);
                },
              ),
              const SizedBox(height: 24),

              // 5. MY COURSES (HORIZONTAL SCROLLING)
              const Text(
                'My Courses',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2235),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 215,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: enrolledCourses.length,
                  itemBuilder: (context, index) {
                    return CourseCard(course: enrolledCourses[index]);
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'Haniya',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2235),
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade300, width: 1.5),
          ),
          child: const CircleAvatar(
            radius: 24,
            backgroundColor: Color(0xFFE8EAF6),
            child: Icon(
              Icons.person_rounded,
              size: 28,
              color: Color(0xFF5443B8),
            ),
          ),
        ),
      ],
    );
  }
}
