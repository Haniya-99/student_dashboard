# Modern Student Dashboard App UI

## About the Project
Modern Student Dashboard App UI is a single-screen mobile application built with Flutter for university students at Addis Ababa University. It provides an organized overview of academic life, including enrolled courses, assignments due, GPA, attendance, quick service shortcuts, recent academic updates, and course progress tracking.

## Application Screenshot
![Modern Student Dashboard Screenshot](assets/screenshot.png)

## Widgets and Concepts Used
- **Layout & Structure:** `Scaffold`, `SafeArea`, `SingleChildScrollView`, `Column`, `Row`, `Expanded`, `SizedBox`, `Container`, `Padding`
- **Cards & Visual Elements:** `Card`, `CircleAvatar`, `Icon`, `Text`, `ClipRRect`, `LinearProgressIndicator`
- **Grids & Lists:** `GridView.count` (2×2 Quick Actions grid) and `ListView.builder` (vertical Recent Activity list and horizontal My Courses carousel)
- **Code Organization & Theming:** Extracted reusable custom widgets (`StatCard`, `QuickActionCard`, `ActivityTile`, `CourseCard`), separated hardcoded models (`dashboard_data.dart`), and applied consistent Material 3 colors and typography.

## Git Commit History
This repository was built incrementally with meaningful commits tracking each development stage:
1. Initial Flutter project setup for `student_dashboard`
2. Add header and overview statistics cards
3. Add Quick Actions grid and Recent Activity list
4. Add horizontal My Courses section, reusable CourseCard widget, screenshot, and README
