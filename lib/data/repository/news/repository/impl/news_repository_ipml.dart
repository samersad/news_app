import 'package:injectable/injectable.dart';
import 'package:news_app/data/repository/news/data_source/remote/news_remote_data_source.dart';
import 'package:news_app/data/repository/news/repository/news_repository.dart';
import 'package:news_app/data/repository/sources/data_sources/remote/source_remote_data_source.dart';
import 'package:news_app/model/NewsResponse.dart';

import 'package:news_app/model/SourceResponse.dart';
@Injectable(as:NewsRepository )
class NewsRepositoryIpml implements NewsRepository{
   NewsRemoteDataSource remoteDataSource;
  NewsRepositoryIpml({required this.remoteDataSource});
  @override
  Future<NewsResponse> getNewsBySourceId(String sourceID) {
  return remoteDataSource.getNewsBySourceId(sourceID);
  }

  
}