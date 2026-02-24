import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky_u/core/enums/task_item_actions_enum.dart';
import 'package:tasky_u/core/services/preferences_maneger.dart';
import 'package:tasky_u/core/theme/theme_controller.dart';
import 'package:tasky_u/core/widgets/custom_text_form_field.dart';
import 'package:tasky_u/models/task_model.dart';

class TaskListWidget extends StatelessWidget {
  const TaskListWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    required this.onDelete,
    required this.emptyMessage,
    required this.onEdit,
  });

  final List<TaskModel> tasks;
  final Function(bool?, int?) onTap;
  final Function(int) onDelete;
  final Function onEdit;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? Center(
            child: Text(
              emptyMessage,
              style: const TextStyle(
                color: Color(0xff15B86C),
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
          )
        : Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: tasks.length,
              padding: const EdgeInsets.only(bottom: 50),
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                return Container(
                  height: 56,
                  width: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 8),
                      Checkbox(
                        value: tasks[index].isChecked,
                        onChanged: (bool? value) {
                          onTap(value, index);
                        },
                        activeColor: const Color(0xff15B86C),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tasks[index].taskName,
                              style: TextStyle(
                                color: tasks[index].isChecked
                                    ? const Color(0xffA0A0A0)
                                    : Theme.of(
                                        context,
                                      ).textTheme.titleMedium!.color,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                decoration: tasks[index].isChecked
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                decorationColor: const Color(0xffA0A0A0),
                                overflow: TextOverflow.ellipsis,
                              ),
                              maxLines: 1,
                            ),
                            if (tasks[index].taskDescription.isNotEmpty)
                              Text(
                                tasks[index].taskDescription,
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).textTheme.titleSmall!.color,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                maxLines: 1,
                              ),
                          ],
                        ),
                      ),
                      PopupMenuButton<TaskItemActionsEnum>(
                        icon: Icon(
                          Icons.more_vert,
                          color: ThemeController.isDark()
                              ? (tasks[index].isChecked
                                    ? const Color(0xffA0A0A0)
                                    : const Color(0xffC6C6C6))
                              : (tasks[index].isChecked
                                    ? const Color(0xff6A6A6A)
                                    : const Color(0xff3A4640)),
                        ),
                        onSelected: (value) async {
                          switch (value) {
                            case TaskItemActionsEnum.markAsDone:
                              onTap(!tasks[index].isChecked, index);
                              break;
                            case TaskItemActionsEnum.edit:
                              GlobalKey<FormState> key = GlobalKey<FormState>();
                              TextEditingController taskNameController =
                                  TextEditingController(
                                    text: tasks[index].taskName,
                                  );
                              TextEditingController taskDescriptionController =
                                  TextEditingController(
                                    text: tasks[index].taskDescription,
                                  );
                              bool isPriority = tasks[index].isPriority;
                              final result = await showModelSheet(
                                context,
                                key,
                                taskNameController,
                                taskDescriptionController,
                                isPriority,
                                index,
                              );
                              if (result == true) {
                                onEdit();
                              }
                              break;
                            case TaskItemActionsEnum.delete:
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: const Text("Confirm Delete"),
                                    content: const Text(
                                      "Are you sure you want to delete this task?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: Text(
                                          "Cancel",
                                          style: TextStyle(
                                            color: Theme.of(
                                              context,
                                            ).textTheme.titleMedium!.color,
                                          ),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          onDelete(index);
                                          Navigator.of(context).pop();
                                        },
                                        child: const Text(
                                          "Delete",
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                              break;
                          }
                        },
                        itemBuilder: (context) => TaskItemActionsEnum.values
                            .map(
                              (e) => PopupMenuItem(
                                value: e,
                                child: Text(
                                  e.name,
                                  style: TextStyle(
                                    color: Theme.of(
                                      context,
                                    ).textTheme.titleMedium!.color,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
  }

  Future<bool?> showModelSheet(
    BuildContext context,
    GlobalKey<FormState> key,
    TextEditingController taskNameController,
    TextEditingController taskDescriptionController,
    bool isPriority,
    int index,
  ) {
    return showModalBottomSheet<bool?>(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Form(
                key: key,
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "High Priority",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall!
                                        .copyWith(fontSize: 16),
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
                          fixedSize: Size(
                            MediaQuery.of(context).size.width,
                            40,
                          ),
                        ),
                        onPressed: () async {
                          if (key.currentState?.validate() ?? false) {
                            final taskJson = PreferencesManeger().getString(
                              "tasks",
                            );

                            List<dynamic> listTask = [];
                            if (taskJson != null) {
                              listTask = jsonDecode(taskJson);
                            }
                            TaskModel model = TaskModel(
                              taskName: taskNameController.text,
                              taskDescription: taskDescriptionController.text,
                              isPriority: isPriority,
                              id: tasks[index].id,
                              isChecked: tasks[index].isChecked,
                            );

                            final taskToEdit = listTask.firstWhere(
                              (element) => element["id"] == tasks[index].id,
                            );
                            final int taskIndex = listTask.indexOf(taskToEdit);
                            listTask[taskIndex] = model;
                            final taskEncode = jsonEncode(listTask);
                            await PreferencesManeger().setString(
                              "tasks",
                              taskEncode,
                            );
                            Navigator.of(
                              // ignore: use_build_context_synchronously
                              context,
                            ).pop(true);
                          }
                        },
                        label: const Text("Edit Task"),
                        icon: const Icon(Icons.edit),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
