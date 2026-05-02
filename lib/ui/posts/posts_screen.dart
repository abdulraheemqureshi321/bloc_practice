


import 'package:bloc_practice/bloc/posts/posts_bloc.dart';
import 'package:bloc_practice/bloc/posts/posts_events.dart';
import 'package:bloc_practice/bloc/posts/posts_state.dart';
import 'package:bloc_practice/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  @override
  void initState() {
    context.read<PostsBloc>().add(PostsFetched());
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Posts Screen'),
        centerTitle: true,
      ),
      body: BlocBuilder<PostsBloc, PostsState>(builder: (context, state){

        switch(state.status){
          case PostStatus.loading:
            return Center(child: CircularProgressIndicator());
          case PostStatus.success:
            return ListView.builder(
              itemCount: state.posts.length,
              itemBuilder: (context, index){
                final post = state.posts[index];
          return Padding(
            padding: EdgeInsets.all(8.0),
            child: Card(
              child: ListTile(
                title: Text(post.name.toString()),
                subtitle: Text(post.body.toString()),
              ),
            ),
          );
        });
          case PostStatus.failure:
            return Text(state.message.toString());
          
        }
        
      }),
    );
  }
}