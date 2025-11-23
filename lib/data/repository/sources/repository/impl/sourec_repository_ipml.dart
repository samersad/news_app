import 'package:injectable/injectable.dart';
import 'package:news_app/data/repository/sources/data_sources/local/source_local_data_source.dart';
import 'package:news_app/data/repository/sources/data_sources/remote/source_remote_data_source.dart';
import 'package:news_app/data/repository/sources/repository/source_repository.dart';
import 'package:news_app/model/SourceResponse.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
@Injectable(as: SourceRepository)
class SourceRepositoryImpl implements SourceRepository{
  SourceRemoteDataSource remoteDataSource;
  SourceLocalDataSource localDataSource;
  SourceRepositoryImpl({required this.remoteDataSource,required this.localDataSource});
  @override
  Future<SourceResponse> getSources({required String categoryId}) async{
    final List<ConnectivityResult> connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.mobile)||
        (connectivityResult.contains(ConnectivityResult.wifi)) ) {
      var sourceResponse=await remoteDataSource.getSources(categoryId);
      //save it
      localDataSource.saveSources(sourceResponse,categoryId);
      return sourceResponse;
    }  else{
      return localDataSource.getSource(categoryId);
    }
  }

}