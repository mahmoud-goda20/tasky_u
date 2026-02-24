import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasky_u/core/services/preferences_maneger.dart';
import 'package:tasky_u/models/task_model.dart';
import 'package:tasky_u/screens/add_task_screen.dart';
import 'package:tasky_u/widgets/achieved_task_widget.dart';
import 'package:tasky_u/widgets/high_priority_task_widget.dart';
import 'package:tasky_u/widgets/sliver_task_list_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? username;
  String? userProfileImagePath;
  List<TaskModel> tasks = [];
  int totalTasks = 0;
  int totalDoneTasks = 0;
  double percent = 0;

  @override
  void initState() {
    super.initState();

    _getusername();
    _loadTask();
  }

  void _getusername() async {
    setState(() {
      username = PreferencesManeger().getString("username");
      userProfileImagePath = PreferencesManeger().getString("profileImagePath");
    });
  }

  void _loadTask() async {
    final finalTask = PreferencesManeger().getString("tasks");
    if (finalTask != null) {
      final taskAfterDecode = jsonDecode(finalTask) as List<dynamic>;

      setState(() {
        tasks = taskAfterDecode
            .map((element) => TaskModel.fromJson(element))
            .toList();
        _calculartPercenr();
      });
    }
  }

  void _calculartPercenr() {
    totalTasks = tasks.length;
    totalDoneTasks = tasks.where((e) => e.isChecked).length;
    percent = totalTasks == 0 ? 0 : totalDoneTasks / totalTasks;
  }

  void _doneTask(bool? value, int? index) async {
    setState(() {
      tasks[index!].isChecked = value ?? false;
      _calculartPercenr();
    });

    final updatedTasks = tasks.map((element) => element.toJson()).toList();
    await PreferencesManeger().setString("tasks", jsonEncode(updatedTasks));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SizedBox(
        height: 40,
        child: FloatingActionButton.extended(
          onPressed: () async {
            final bool? result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddTaskScreen()),
            );
            if (result != null && result) {
              _loadTask();
            }
          },
          backgroundColor: const Color(0xff15B86C),
          foregroundColor: const Color(0xffFFFCFC),
          label: const Text("Add New Task"),
          icon: const Icon(Icons.add),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: userProfileImagePath != null
                              ? FileImage(File(userProfileImagePath!))
                              : AssetImage("assets/images/Thumbnail.png"),
                          backgroundColor: Colors.transparent,
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Good Evening, $username",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              "One task at a time. One step closer.",
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Yuhuu ,Your work Is ",
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Row(
                      children: [
                        Text(
                          "almost done !",
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        SvgPicture.asset("assets/images/hand.svg"),
                      ],
                    ),
                    SizedBox(height: 16),
                    AchievedTaskWidget(
                      totalDoneTasks: totalDoneTasks,
                      totalTasks: totalTasks,
                      percent: percent,
                    ),
                    SizedBox(height: 8),
                    HighPriorityTaskWidget(
                      tasks: tasks,
                      onTap: (bool? value, int? index) {
                        _doneTask(value, index);
                      },
                      refresh: () {
                        _loadTask();
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 24, bottom: 16),
                      child: Text(
                        "My Tasks",
                        style: Theme.of(
                          context,
                        ).textTheme.displaySmall!.copyWith(fontSize: 20),
                      ),
                    ),
                  ],
                ),
              ),
              SliverTaskListWidget(
                tasks: tasks,
                onTap: (bool? value, int? index) {
                  _doneTask(value, index);
                },
                onDelete: (int index) {
                  setState(() {
                    tasks.removeAt(index);
                    _calculartPercenr();
                  });
                  final updatedTasks = tasks
                      .map((element) => element.toJson())
                      .toList();
                  PreferencesManeger().setString(
                    "tasks",
                    jsonEncode(updatedTasks),
                  );
                },
                onEdit: () {
                  _loadTask();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
