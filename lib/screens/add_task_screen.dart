import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky_u/core/services/preferences_maneger.dart';
import 'package:tasky_u/core/widgets/custom_text_form_field.dart';
import 'package:tasky_u/models/task_model.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController taskNameController = TextEditingController();

  final TextEditingController taskDescriptionController =
      TextEditingController();

  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  bool isPriority = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Task")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Form(
          key: _key,
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextFormField(
                          fieldTittle: "Task Name",
                          controller: taskNameController,
                          hintText: "Finish UI design for login screen",
                          validator: (String? value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please Enter Task Name";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        CustomTextFormField(
                          fieldTittle: "Task Description",
                          controller: taskDescriptionController,
                          hintText:
                              "Finish onboarding UI and hand off to devs by Thursday.",
                          maxLines: 5,
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "High Priority",
                              style: Theme.of(
                                context,
                              ).textTheme.displaySmall!.copyWith(fontSize: 16),
                            ),
                            Switch(
                              value: isPriority,
                              onChanged: (bool value) {
                                setState(() {
                                  isPriority = !isPriority;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(MediaQuery.of(context).size.width, 40),
                  ),
                  onPressed: () async {
                    if (_key.currentState?.validate() ?? false) {
                      final taskJson = PreferencesManeger().getString("tasks");

                      List<dynamic> listTask = [];
                      if (taskJson != null) {
                        listTask = jsonDecode(taskJson);
                      }
                      TaskModel model = TaskModel(
                        taskName: taskNameController.text,
                        taskDescription: taskDescriptionController.text,
                        isPriority: isPriority,
                        id: listTask.length + 1,
                      );

                      listTask.add(model.toJson());
                      final taskEncode = jsonEncode(listTask);
                      await PreferencesManeger().setString("tasks", taskEncode);

                      // ignore: use_build_context_synchronously
                      Navigator.of(context).pop(true);
                    }
                  },
                  label: const Text("Add Task"),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
