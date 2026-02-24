import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky_u/core/services/preferences_maneger.dart';
import 'package:tasky_u/models/task_model.dart';
import 'package:tasky_u/widgets/task_list_widget.dart';

class CompletTasksScreen extends StatefulWidget {
  const CompletTasksScreen({super.key});

  @override
  State<CompletTasksScreen> createState() => _CompletTasksScreenState();
}

class _CompletTasksScreenState extends State<CompletTasksScreen> {
  List<TaskModel> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTask();
  }

  void _loadTask() async {
    final finalTask = PreferencesManeger().getString("tasks");
    if (finalTask != null) {
      final taskAfterDecode = jsonDecode(finalTask) as List<dynamic>;

      setState(() {
        tasks = taskAfterDecode
            .map((element) => TaskModel.fromJson(element))
            .where((element) => element.isChecked)
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Completed Tasks")),
      body: TaskListWidget(
        emptyMessage: "No Tasks Found !!",
        tasks: tasks,
        onTap: (bool? value, int? index) async {
          setState(() {
            tasks[index!].isChecked = value ?? false;
          });
          final allData = PreferencesManeger().getString("tasks");
          if (allData != null) {
            List<TaskModel> allDataList = (jsonDecode(allData) as List)
                .map((element) => TaskModel.fromJson(element))
                .toList();
            final int newIndex = allDataList.indexWhere(
              (e) => e.id == tasks[index!].id,
            );
            allDataList[newIndex] = tasks[index!];
            await PreferencesManeger().setString(
              "tasks",
              jsonEncode(allDataList),
            );
            _loadTask();
          }
        },
        onDelete: (int index) async {
          final allData = PreferencesManeger().getString("tasks");
          if (allData != null) {
            List<TaskModel> allDataList = (jsonDecode(allData) as List)
                .map((element) => TaskModel.fromJson(element))
                .toList();
            allDataList.removeWhere((e) => e.id == tasks[index].id);
            await PreferencesManeger().setString(
              "tasks",
              jsonEncode(allDataList),
            );
            _loadTask();
          }
        }, onEdit:(){
          _loadTask();
        },
      ),
    );
  }
}
