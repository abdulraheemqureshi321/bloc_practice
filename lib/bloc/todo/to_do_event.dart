

import 'package:equatable/equatable.dart';

abstract class ToDoEvent extends Equatable{
  ToDoEvent();
}

class AddToDoEvent extends ToDoEvent{
  final String task;
  AddToDoEvent({required this.task});
  @override
  // TODO: implement props
  List<Object?> get props => [task];
}

class DeleteToDoEvent extends ToDoEvent{
  final Object task;
  DeleteToDoEvent(this.task);
  @override
  // TODO: implement props
  List<Object?> get props => [task];

}