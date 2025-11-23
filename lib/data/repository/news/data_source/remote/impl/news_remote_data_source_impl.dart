import 'package:injectable/injectable.dart';
import 'package:news_app/api/api_manger.dart';
import 'package:news_app/data/repository/news/data_source/remote/news_remote_data_source.dart';
import 'package:news_app/data/repository/news/repository/impl/news_repository_ipml.dart';
import 'package:news_app/model/NewsResponse.dart';
@Injectable(as:NewsRemoteDataSource )

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource{
  ApiManger apiManger;
  NewsRemoteDataSourceImpl({required this.apiManger});
  @override
  Future<NewsResponse> getNewsBySourceId(String sourceID) {
    return apiManger.getNews(sourceId: sourceID);
  }
  
}