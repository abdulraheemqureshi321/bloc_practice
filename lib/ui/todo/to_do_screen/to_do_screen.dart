

import 'package:bloc_practice/bloc/todo/to_do_bloc.dart';
import 'package:bloc_practice/bloc/todo/to_do_event.dart';
import 'package:bloc_practice/bloc/todo/to_do_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ToDoScreen extends StatefulWidget {
  const ToDoScreen({super.key});

  @override
  State<ToDoScreen> createState() => _ToDoScreenState();
}

class _ToDoScreenState extends State<ToDoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todo App'),
        centerTitle: true,
      ),
      body: BlocBuilder<ToDoBloc, ToDoState>(
        builder: (context, state){
          if(state.toDoList.isEmpty){
            return Center(child: Text('No ToDoList Found'),);
          }
          else if(state.toDoList.isNotEmpty){
            return ListView.builder(
        itemCount: state.toDoList.length,
        itemBuilder: (context, index){
          return ListTile(
            title: Text(state.toDoList[index]),
            trailing: IconButton(
              onPressed: (){
                context.read<ToDoBloc>().add(DeleteToDoEvent(state.toDoList[index]));
            }, icon: Icon(Icons.delete)),
          );
      }
      );    
          }
          else{
            return SizedBox();
          }
        
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          for(int i =0; i<10; i++){
          context.read<ToDoBloc>().add(AddToDoEvent(task: 'Task'+i.toString()));
          }
        },
        child: Icon(Icons.add),),
    );
  }
}