

import 'package:hive/hive.dart';

import '../../../../../../model/SourceResponse.dart';
import '../source_local_data_source.dart';

//http
class SourceLocalDataImpl implements SourceLocalDataSource{
  @override
  Future<SourceResponse> getSource(String categoryId) {
    // TODO: implement getSource
    throw UnimplementedError();
  }

  @override
  void saveSources(SourceResponse sourceResponse) async {
   var box=await Hive.box("sources");
   box.put("sourceTab", sourceResponse);
   await  box.close();

      }

}