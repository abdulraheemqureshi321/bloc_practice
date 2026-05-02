import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bloc_practice/model/posts_model.dart';
import 'package:http/http.dart' as http;

class PostRepository {


  Future<List<PostModel>> fetchPosts() async{
    try{
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/comments'));
      if(response.statusCode == 200){
        final body = json.decode(response.body) as List;
        return body.map((e){
          return PostModel(
            postId: e['postId'],
            id: e['id'],
            name: e['name'],
            email: e['email'],
            body: e['body']
          );
        }).toList();
      }
    }on SocketException {
      throw Exception('Error while fetching posts');
    }on TimeoutException{
      throw Exception('Error while fetching posts');
    }
    throw Exception('Error while fetching posts');
  }
}