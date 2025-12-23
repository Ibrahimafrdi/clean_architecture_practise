import 'dart:async';

import 'package:clean_practice/features/daily_news/data/data_source/local/dao/article_dao.dart';
import 'package:clean_practice/features/daily_news/data/models/articel.dart';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
part 'app_database.g.dart';

@Database(version: 1, entities: [ArticalModel])
abstract class AppDatabase extends FloorDatabase {
  ArticleDao get articleDao;
}
