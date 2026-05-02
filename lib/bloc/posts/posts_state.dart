

import 'package:bloc_practice/model/posts_model.dart';
import 'package:bloc_practice/utils/enums.dart';
import 'package:equatable/equatable.dart';

class PostsState extends Equatable{
  final PostStatus status;
  final List<PostModel> posts;
  final String? message;
  const PostsState({this.status = PostStatus.loading, this.posts = const <PostModel>[], this.message = ''});
  @override
  // TODO: implement props
  List<Object?> get props => [status, posts, message]; 



  PostsState copyWith({PostStatus? status, List<PostModel>? posts, String? message}){
    return PostsState(
      status: status ?? this.status,
      posts: posts ?? this.posts,
      message: message ?? this.message
    );
  }
}