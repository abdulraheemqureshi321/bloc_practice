import 'package:bloc_practice/bloc/counter/counter_bloc.dart';
import 'package:bloc_practice/bloc/favourite_app/favourite_pp_bloc.dart';
import 'package:bloc_practice/bloc/image_picker/image_picker_bloc.dart';
import 'package:bloc_practice/bloc/posts/posts_bloc.dart';
import 'package:bloc_practice/bloc/switch_example/switch_bloc.dart';
import 'package:bloc_practice/bloc/todo/to_do_bloc.dart';
import 'package:bloc_practice/repository/favourite_repository.dart';
import 'package:bloc_practice/ui/counter/counter_screen.dart';
import 'package:bloc_practice/ui/favourite_app/favourite_app_screen.dart';
import 'package:bloc_practice/ui/image_picker/image_picker_screen.dart';
import 'package:bloc_practice/ui/posts/posts_screen.dart';
import 'package:bloc_practice/ui/switch_example_screen.dart/switch_example_screen.dart';
import 'package:bloc_practice/ui/todo/to_do_screen/to_do_screen.dart';
import 'package:bloc_practice/utils/image_picker_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main(){
  runApp(MyApp());
}




class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CounterBloc()),
        BlocProvider(create: (context) => SwitchBloc()),
        BlocProvider(create: (context) => ImagePickerBloc(ImagePickerUtils())),
        BlocProvider(create: (context) => ToDoBloc()),
        BlocProvider(create: (context) => FavouriteBloc(FavouriteRepository()),),
        BlocProvider(create: (context) => PostsBloc())
      ],
      child: MaterialApp(
        themeMode: ThemeMode.dark,
        theme: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: true
        ),
      home: PostsScreen(),
      ),
    );
  }
}

