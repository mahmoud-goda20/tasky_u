import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tasky_u/core/theme/theme_controller.dart';
import 'package:tasky_u/models/task_model.dart';
import 'package:tasky_u/screens/high_priority_screen.dart';

class HighPriorityTaskWidget extends StatelessWidget {
  const HighPriorityTaskWidget({
    super.key,
    required this.onTap,
    required this.tasks,
    required this.refresh,
  });

  final List<TaskModel> tasks;
  final Function(bool?, int?) onTap;
  final Function refresh;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    "High Priority Tasks",
                    style: TextStyle(
                      color: Color(0xff15B86C),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount:
                      tasks.reversed.where((e) => e.isPriority).length > 4
                      ? 4
                      : tasks.reversed.where((e) => e.isPriority).length,
                  itemBuilder: (context, index) {
                    final task = tasks.reversed
                        .where((e) => e.isPriority)
                        .toList()[index];
                    return Row(
                      children: [
                        Checkbox(
                          value: task.isChecked,
                          onChanged: (bool? value) {
                            final index = tasks.indexWhere(
                              (e) => e.id == task.id,
                            );
                            onTap(value, index);
                          },
                          activeColor: const Color(0xff15B86C),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            task.taskName,
                            style: TextStyle(
                              color: task.isChecked
                                  ? const Color(0xffA0A0A0)
                                  : Theme.of(
                                      context,
                                    ).textTheme.titleMedium!.color,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              decoration: task.isChecked
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              decorationColor: const Color(0xffA0A0A0),
                              overflow: TextOverflow.ellipsis,
                            ),
                            maxLines: 1,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HighPriorityScreen()),
              );
              refresh();
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 40,
                width: 40,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.primaryContainer,
                  border: Border.all(color: Color(0xff6E6E6E), width: 1.2),
                ),
                child: SvgPicture.asset(
                  "assets/images/arrow-up-right.svg",
                  colorFilter: ColorFilter.mode(
                    ThemeController.isDark()
                        ? Color(0xffC6C6C6)
                        : Color(0xff3A4640),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
