// import 'package:news_app/api/api_manger.dart';
// import 'package:news_app/data/repository/news/data_source/remote/impl/news_remote_data_source_impl.dart';
// import 'package:news_app/data/repository/news/data_source/remote/news_remote_data_source.dart';
// import 'package:news_app/data/repository/news/repository/impl/news_repository_ipml.dart';
// import 'package:news_app/data/repository/news/repository/news_repository.dart';
// import 'package:news_app/data/repository/sources/data_sources/local/impl/source_local_data_impl.dart';
// import 'package:news_app/data/repository/sources/data_sources/local/source_local_data_source.dart';
// import 'package:news_app/data/repository/sources/data_sources/remote/impl/source_remote_data_impl.dart';
// import 'package:news_app/data/repository/sources/repository/impl/sourec_repository_ipml.dart';
// import 'package:news_app/data/repository/sources/repository/source_repository.dart';
//
// SourceRepository injectSourceRepository(){
//   return SourceRepositoryImpl(remoteDataSource: injectSourceRemoteDataSource(), localDataSource: injectSourceLocalDataSource());
// }
// SourceRemoteDataSourceImpl injectSourceRemoteDataSource(){
//   return SourceRemoteDataSourceImpl(apiManger: ApiManger.getInstance());
// }
// SourceLocalDataSource injectSourceLocalDataSource(){
//   return SourceLocalDataSourceImpl();
// }
//
// // ______________________________________
// NewsRepository injectNewsRepository(){
//   return NewsRepositoryIpml(remoteDataSource: injectNewsRemoteDataSource());
// }
// NewsRemoteDataSource injectNewsRemoteDataSource(){
//   return NewsRemoteDataSourceImpl(apiManger: ApiManger.getInstance());
// }