import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:todos_api/todos_api.dart';

part 'edit_todo_event.dart';
part 'edit_todo_state.dart';

class EditTodoBloc extends Bloc<EditTodoEvent, EditTodoState> {
  final TodosRepository todosRepository;

  EditTodoBloc({required this.todosRepository, Todo? initialTodo})
    : super(
        EditTodoState(
          title: initialTodo?.title ?? '',
          description: initialTodo?.description ?? '',
          initialTodo: initialTodo,
        ),
      ) {
    on<EditTodoTitleChanged>(
      (event, emit) => emit(state.copyWith(title: () => event.value)),
    );
    on<EditTodoDescriptionChanged>(
      (event, emit) => emit(state.copyWith(description: () => event.value)),
    );
    on<EditTodoSubmitted>(_onSubmitted);
  }

  Future<void> _onSubmitted(
    EditTodoSubmitted event,
    Emitter<EditTodoState> emit,
  ) async {
    emit(state.copyWith(status: () => EditTodoStatus.loading));
    try {
      final base = state.initialTodo ?? Todo(title: state.title);
      final updated = base.copyWith(
        title: state.title,
        description: state.description,
      );
      await todosRepository.saveTodo(updated);
      emit(state.copyWith(status: () => EditTodoStatus.success));
    } catch (_) {
      emit(state.copyWith(status: () => EditTodoStatus.failure));
    }
  }
}
