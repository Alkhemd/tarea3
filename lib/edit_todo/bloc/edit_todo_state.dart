part of 'edit_todo_bloc.dart';

enum EditTodoStatus { initial, loading, success, failure }

final class EditTodoState extends Equatable {
  const EditTodoState({
    this.status = EditTodoStatus.initial,
    this.title = '',
    this.description = '',
    this.initialTodo,
  });

  final EditTodoStatus status;
  final String title;
  final String description;
  final Todo? initialTodo;

  bool get isNewTodo => initialTodo == null;

  EditTodoState copyWith({
    EditTodoStatus Function()? status,
    String Function()? title,
    String Function()? description,
    Todo? Function()? initialTodo,
  }) {
    return EditTodoState(
      status: status != null ? status() : this.status,
      title: title != null ? title() : this.title,
      description: description != null ? description() : this.description,
      initialTodo: initialTodo != null ? initialTodo() : this.initialTodo,
    );
  }

  @override
  List<Object?> get props => [status, title, description, initialTodo];
}
