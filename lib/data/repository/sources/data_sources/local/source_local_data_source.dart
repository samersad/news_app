import 'package:news_app/model/SourceResponse.dart';

abstract class SourceLocalDataSource {
  Future<SourceResponse> getSource(String categoryId);
  void saveSources(SourceResponse sourceResponse,String categoryId);
}