import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/todos_overview/bloc/todos_overview_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodosOverviewOptionsButton extends StatelessWidget {
  const TodosOverviewOptionsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) async {
        switch (value) {
          case 'toggle_all':
            context.read<TodosOverviewBloc>().add(
              const TodosOverviewToggleAllRequested(),
            );
            break;
          case 'clear_completed':
            context.read<TodosOverviewBloc>().add(
              const TodosOverviewClearCompletedRequested(),
            );
            break;
          case 'clear_all':
            final confirmed = await showDialog<bool>(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: const Color(0xFF2D2D2D),
                  title: const Text('Clear All Data'),
                  content: const Text(
                    'This will delete all todos and reset the app. Are you sure?',
                  ),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: const Text(
                        'Clear All',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                );
              },
            );
            if (confirmed == true) {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All data cleared. Please restart the app.'),
                  ),
                );
              }
            }
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'toggle_all', child: Text('Toggle all')),
        const PopupMenuItem(
          value: 'clear_completed',
          child: Text('Clear completed'),
        ),
        const PopupMenuItem(
          value: 'clear_all',
          child: Text(
            'Clear all data',
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    );
  }
}
