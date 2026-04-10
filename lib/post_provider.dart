import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'post_model.dart';

final postProvider = FutureProvider<List<Post>>((ref) async {
  final responce = await http.get(Uri.parse('https://dummyjson.com/posts'));
  final data = jsonDecode(responce.body);
  final List posts = data['posts'];
  return posts.map((e) => Post.fromJson(e)).toList();
});
