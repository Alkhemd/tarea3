import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:todos_api/todos_api.dart';

part 'stats_event.dart';
part 'stats_state.dart';

class StatsBloc extends Bloc<StatsEvent, StatsState> {
  final TodosRepository todosRepository;
  StreamSubscription<List<Todo>>? _sub;

  StatsBloc({required this.todosRepository}) : super(const StatsState()) {
    on<StatsSubscriptionRequested>(_onSubscriptionRequested);
    on<_StatsUpdated>((event, emit) {
      emit(
        StatsState(
          total: event.total,
          active: event.active,
          completed: event.completed,
        ),
      );
    });
  }

  Future<void> _onSubscriptionRequested(
    StatsSubscriptionRequested event,
    Emitter<StatsState> emit,
  ) async {
    await _sub?.cancel();
    _sub = todosRepository.getTodos().listen((todos) {
      final total = todos.length;
      final completed = todos.where((t) => t.isCompleted).length;
      final active = total - completed;
      add(_StatsUpdated(total: total, active: active, completed: completed));
    });
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
