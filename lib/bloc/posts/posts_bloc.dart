

import 'package:bloc_practice/bloc/posts/posts_events.dart';
import 'package:bloc_practice/bloc/posts/posts_state.dart';
import 'package:bloc_practice/repository/post_repository.dart';
import 'package:bloc_practice/utils/enums.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState>{
  PostRepository postRepository = PostRepository();
  PostsBloc() : super(PostsState()){
    on<PostsFetched>(fetchPosts);
  }

  void fetchPosts(PostsFetched event, Emitter<PostsState> emit)async{

    await postRepository.fetchPosts().then((value){
      emit(state.copyWith(status: PostStatus.success, posts: value));
    }).onError((error, stackTrace){
      print(error);
      print(stackTrace);
      emit(state.copyWith(status: PostStatus.failure, message: error.toString()));
    });
  }

  
}