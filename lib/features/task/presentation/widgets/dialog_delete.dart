import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/task/model/task_model/task_model.dart';
import 'package:todoapp/features/task/presentation/cubit/task/task_state.dart';

import '../cubit/task/task_cubit.dart';

class DialogDelete extends StatelessWidget {
  const DialogDelete({super.key, required this.task});
  final TaskModel task;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Warning',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: const Text('are you sure to delete ?'),
      actions: [
        TextButton(
          onPressed: () {
            context.read<TaskCubit>().deleteTask(task.id);
            Navigator.pop(context);
          },
          child: const Text('ok'),
        ),
        TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel'))
      ],
    );
  }
}
