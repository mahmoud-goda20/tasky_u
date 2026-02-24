import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tasky_u/core/theme/theme_controller.dart';
import 'package:tasky_u/screens/complet_tasks_screen.dart';
import 'package:tasky_u/screens/home_screen.dart';
import 'package:tasky_u/screens/profile_screen.dart';
import 'package:tasky_u/screens/tasks_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Widget> _screens = [
    const HomeScreen(),
    const TasksScreen(),
    const CompletTasksScreen(),
    const ProfileScreen(),
  ];
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (int? index) {
          setState(() {
            _currentIndex = index ?? 0;
          });
        },
        currentIndex: _currentIndex,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/images/Home (2).svg",
              colorFilter: ColorFilter.mode(
                ThemeController.isDark()
                    ? (_currentIndex == 0
                          ? const Color(0xff15B86C)
                          : const Color(0xffC6C6C6))
                    : (_currentIndex == 0
                          ? const Color(0xff15B86C)
                          : const Color(0xff3A4640)),
                BlendMode.srcIn,
              ),
            ),
            label: "Home", 
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/images/todo.svg",
              colorFilter: ColorFilter.mode(
                ThemeController.isDark()
                    ? (_currentIndex == 1
                          ? const Color(0xff15B86C)
                          : const Color(0xffC6C6C6))
                    : (_currentIndex == 1
                          ? const Color(0xff15B86C)
                          : const Color(0xff3A4640)),
                BlendMode.srcIn,
              ),
            ),
            label: "To Do",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/images/complet.svg",
              colorFilter: ColorFilter.mode(
                ThemeController.isDark()
                    ? (_currentIndex == 2
                          ? const Color(0xff15B86C)
                          : const Color(0xffC6C6C6))
                    : (_currentIndex == 2
                          ? const Color(0xff15B86C)
                          : const Color(0xff3A4640)),
                BlendMode.srcIn,
              ),
            ),
            label: "Completed",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/images/profile (2).svg",
              colorFilter: ColorFilter.mode(
                ThemeController.isDark()
                    ? (_currentIndex == 3
                          ? const Color(0xff15B86C)
                          : const Color(0xffC6C6C6))
                    : (_currentIndex == 3
                          ? const Color(0xff15B86C)
                          : const Color(0xff3A4640)),
                BlendMode.srcIn,
              ),
            ),
            label: "Profile",
          ),
        ],
      ),
      body: _screens[_currentIndex],
    );
  }
}
