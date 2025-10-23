part of 'edit_todo_bloc.dart';

sealed class EditTodoEvent extends Equatable {
  const EditTodoEvent();

  @override
  List<Object?> get props => [];
}

final class EditTodoTitleChanged extends EditTodoEvent {
  const EditTodoTitleChanged(this.value);
  final String value;

  @override
  List<Object?> get props => [value];
}

final class EditTodoDescriptionChanged extends EditTodoEvent {
  const EditTodoDescriptionChanged(this.value);
  final String value;

  @override
  List<Object?> get props => [value];
}

final class EditTodoSubmitted extends EditTodoEvent {
  const EditTodoSubmitted();
}
