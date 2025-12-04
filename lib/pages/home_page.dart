import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp_pr/consts.dart';
import 'package:newsapp_pr/models/artical.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getNews();
  }

  List<Articles> articals = [];

  final Dio dio = Dio();
  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }

  Future<void> _getNews() async {
    final response = await dio.get(
        "https://newsapi.org/v2/everything?q=tesla&from=2025-09-01&sortBy=publishedAt&apiKey=${NEWS_API_KEY}");

    final articaljson = response.data["articles"] as List;
    setState(() {
      articals = articaljson.map((a) => Articles.fromJson(a)).toList();
      print(articals);
    });
  }
}
