

import 'package:equatable/equatable.dart';

class ToDoState extends Equatable{
  final List<String> toDoList;

  ToDoState({this.toDoList =const []});

  ToDoState copyWith({List<String>? toDoList}){
    return ToDoState(
      toDoList: toDoList ?? this.toDoList
      );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [toDoList];
}