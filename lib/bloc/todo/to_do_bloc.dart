

import 'package:bloc_practice/bloc/todo/to_do_event.dart';
import 'package:bloc_practice/bloc/todo/to_do_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ToDoBloc extends Bloc<ToDoEvent, ToDoState>{
  ToDoBloc(): super(ToDoState()){
    on<AddToDoEvent>(_addToDoEvent);
    on<DeleteToDoEvent>(_removeToDoEvent);
  }


  void _addToDoEvent(AddToDoEvent event , Emitter<ToDoState> emit){
    emit(state.copyWith(toDoList: List.from(state.toDoList)..add(event.task)));

  }

   void _removeToDoEvent(DeleteToDoEvent event , Emitter<ToDoState> emit){
    emit(state.copyWith(toDoList: List.from(state.toDoList)..remove(event.task)));
  }
}