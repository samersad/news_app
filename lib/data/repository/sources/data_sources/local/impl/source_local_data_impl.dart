import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import '../../../../../../model/SourceResponse.dart';
import '../source_local_data_source.dart';

//http
@Injectable(as:SourceLocalDataSource )
class SourceLocalDataSourceImpl implements SourceLocalDataSource{
  @override
  Future<SourceResponse> getSource(String categoryId) async {
   var box=await Hive.openBox("sources");
   //todo map to object
   //return box.get(categoryId);
   return SourceResponse.fromJson(box.get(categoryId));
  }

  @override
  void saveSources(SourceResponse sourceResponse,String categoryId) async {
    Hive.openBox("sources");
   var box=await Hive.openBox("sources");
   //await box.put(categoryId, sourceResponse);//to map
   await box.put(categoryId, sourceResponse.toJson());//to map
   await box.close();

      }

}