import 'package:injectable/injectable.dart';
import 'package:news_app/api/api_manger.dart';
import 'package:news_app/data/repository/sources/data_sources/remote/source_remote_data_source.dart';
import 'package:news_app/model/SourceResponse.dart';

//http
@Injectable(as:SourceRemoteDataSource )
class SourceRemoteDataSourceImpl implements SourceRemoteDataSource{
  ApiManger apiManger;
  SourceRemoteDataSourceImpl ({ required this.apiManger});
  @override
  Future<SourceResponse> getSources(String categoryId) {
    return apiManger.getSources(categoryId: categoryId);
  }
  
}
//dio
// class SourceRemoteDataImpl1 implements SourceRemoteDataSource {
//   @override
//   Future<SourceResponse> getSources(String categoryId) {
//     // TODO: implement getSources
//     throw UnimplementedError();
//   }
//
// }
//retrofit
class SourceRemoteDataImpl2 implements SourceRemoteDataSource {
  @override
  Future<SourceResponse> getSources(String categoryId) {
    // TODO: implement getSources
    throw UnimplementedError();
  }
}