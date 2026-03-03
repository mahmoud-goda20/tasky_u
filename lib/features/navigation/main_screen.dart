import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasky_u/core/theme/theme_controller.dart';
import 'package:tasky_u/features/home/home_screen.dart';
import 'package:tasky_u/features/profile/profile_screen.dart';
import 'package:tasky_u/features/tasks/complete_tasks_screen.dart';
import 'package:tasky_u/features/tasks/todo_tasks_screen.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    TodoTasksScreen(),
    CompleteTasksScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeNotifier,
      builder: (context, themeMode, child) {
        final bool isDark = themeMode == ThemeMode.dark;

        return Scaffold(
          body: _screens[_currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (int index) {
              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  "assets/images/Home (2).svg",
                  colorFilter: ColorFilter.mode(
                    isDark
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
                    isDark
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
                    isDark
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
                    isDark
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
        );
      },
    );
  }
}
