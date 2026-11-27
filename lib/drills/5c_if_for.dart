// Problem: child is red. The icon must change with the status.
// Fix:
//
// Tip:
// - You can use if only inside a list of widgets (children: [...])
//   to conditionally display widgets
// - But here child: expects a single widget....
// - And the ternary (condition ? a : b) picks between 2.
//   Here there are 3.
// - How can we do?
//
// Hint: before return, make a variable:  Icon icon;
//       set it with if / else, then use it:  child: icon

import 'package:flutter/material.dart';

enum TaskStatus { todo, inProgress, done }

class TaskIcon extends StatelessWidget {
  const TaskIcon({super.key, required this.status});

  final TaskStatus status;

  @override
  Widget build(BuildContext context) {
    Icon icon;
    if (status == TaskStatus.todo)
      icon = const Icon(Icons.circle_outlined);
    else if (status == TaskStatus.inProgress)
      icon = const Icon(Icons.timelapse);
    else
      icon = const Icon(Icons.check_circle);

    return Center(
      child: icon,
    );
  }
}
