  import 'package:news_app/model/SourceResponse.dart';

abstract class SourceRepository{
   Future<SourceResponse> getSources({required String categoryId});
  }