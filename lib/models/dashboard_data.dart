import 'package:flutter/material.dart';

class StatItem {
  final String value;
  final String label;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const StatItem({
    required this.value,
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });
}

class QuickActionItem {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const QuickActionItem({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });
}

class ActivityItem {
  final String title;
  final String time;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const ActivityItem({
    required this.title,
    required this.time,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });
}

class CourseItem {
  final String title;
  final String instructor;
  final int currentWeek;
  final int totalWeeks;
  final Color cardColor;
  final IconData icon;

  const CourseItem({
    required this.title,
    required this.instructor,
    required this.currentWeek,
    required this.totalWeeks,
    required this.cardColor,
    required this.icon,
  });
}

const List<StatItem> dashboardStats = [
  StatItem(
    value: '6',
    label: 'Courses\nEnrolled',
    icon: Icons.menu_book_outlined,
    iconColor: Color(0xFF5B4DBC),
    bgColor: Color(0xFFEDEBFB),
  ),
  StatItem(
    value: '3',
    label: 'Assignments\nDue',
    icon: Icons.assignment_outlined,
    iconColor: Color(0xFFD97736),
    bgColor: Color(0xFFFDF0E6),
  ),
  StatItem(
    value: '3.75',
    label: 'GPA',
    icon: Icons.star_border_rounded,
    iconColor: Color(0xFF2E9E6B),
    bgColor: Color(0xFFE6F7EF),
  ),
  StatItem(
    value: '92%',
    label: 'Attendance',
    icon: Icons.event_available_outlined,
    iconColor: Color(0xFF3B82F6),
    bgColor: Color(0xFFEAF2FF),
  ),
];

const List<QuickActionItem> quickActions = [
  QuickActionItem(
    title: 'Schedule',
    icon: Icons.calendar_month_outlined,
    iconColor: Color(0xFF5B4DBC),
    bgColor: Color(0xFFEDEBFB),
  ),
  QuickActionItem(
    title: 'Library',
    icon: Icons.library_books_outlined,
    iconColor: Color(0xFFD97736),
    bgColor: Color(0xFFFDF0E6),
  ),
  QuickActionItem(
    title: 'Grades',
    icon: Icons.school_outlined,
    iconColor: Color(0xFF2E9E6B),
    bgColor: Color(0xFFE6F7EF),
  ),
  QuickActionItem(
    title: 'Messages',
    icon: Icons.chat_outlined,
    iconColor: Color(0xFF3B82F6),
    bgColor: Color(0xFFEAF2FF),
  ),
];

const List<ActivityItem> recentActivities = [
  ActivityItem(
    title: 'Submitted Mobile Dev Assignment 3',
    time: '2 hours ago',
    icon: Icons.upload_outlined,
    iconColor: Color(0xFF5B4DBC),
    bgColor: Color(0xFFEDEBFB),
  ),
  ActivityItem(
    title: 'New Grade Published',
    time: 'Yesterday',
    icon: Icons.workspace_premium_outlined,
    iconColor: Color(0xFF2E9E6B),
    bgColor: Color(0xFFE6F7EF),
  ),
  ActivityItem(
    title: 'New Announcement Available',
    time: '2 days ago',
    icon: Icons.campaign_outlined,
    iconColor: Color(0xFFD97736),
    bgColor: Color(0xFFFDF0E6),
  ),
  ActivityItem(
    title: 'Message Received',
    time: '3 days ago',
    icon: Icons.mail_outline_rounded,
    iconColor: Color(0xFF3B82F6),
    bgColor: Color(0xFFEAF2FF),
  ),
];

const List<CourseItem> enrolledCourses = [
  CourseItem(
    title: 'Mobile App Development',
    instructor: 'Instructor: Mr. Abebe',
    currentWeek: 5,
    totalWeeks: 12,
    cardColor: Color(0xFF5443B8),
    icon: Icons.developer_mode_rounded,
  ),
  CourseItem(
    title: 'Database Systems',
    instructor: 'Instructor: Mr. Dawit',
    currentWeek: 5,
    totalWeeks: 12,
    cardColor: Color(0xFF177E68),
    icon: Icons.storage_rounded,
  ),
  CourseItem(
    title: 'Software Engineering',
    instructor: 'Instructor: Dr. Selam',
    currentWeek: 7,
    totalWeeks: 12,
    cardColor: Color(0xFF2B6CB0),
    icon: Icons.code_rounded,
  ),
];
