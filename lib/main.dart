import 'package:clean_practice/config/theme/theme.dart';
import 'package:clean_practice/features/daily_news/presentation/bloc/article/remote/article_remote_event.dart';
import 'package:clean_practice/features/daily_news/presentation/bloc/article/remote/remote_article_bloc.dart';
import 'package:clean_practice/features/daily_news/presentation/pages/home/daily_news/daily_news.dart';
import 'package:clean_practice/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider<RemoteArticleBloc>(
      create: (context) => sl()..add(GetArticle()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: theme(),
        home: DailyNews(),
      ),
    );
  }
}
