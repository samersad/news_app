import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:news_app/api/end_points.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/model/SourceResponse.dart';

import 'api_constants.dart';
@singleton
class ApiManger{
  //https://newsapi.org/v2/top-headlines/sources?apiKey=6c3d95648f21488da14510b0df98ffac
  // static ApiManger? _instance;
  // //todo private constructor
  // ApiManger._();
  // static ApiManger getInstance(){
  //   _instance ??= ApiManger._();
  //   return _instance!;
  //
  // }
   Future<SourceResponse> getSources({required String categoryId, String q="" }) async {
    Uri url=Uri.https(ApiConstants.baseUrl,EndPoints.sourceApi, {
      "apiKey": ApiConstants.apiKey,
      "category":categoryId,
      "q":q
    });
    try{
      var response=await http.get(url);
      // String responseBody= response.body;  //string to json >>>>>>json to object
      // var json= jsonDecode(responseBody);
      // Source.fromJson(json);
      return SourceResponse.fromJson(jsonDecode(response.body));
    }
    catch(e){
      rethrow ;
    }

  }

   Future<NewsResponse> getNews({
    String sourceId = "", String q = "", int page = 1, int pageSize = 20,
  }) async {
    Uri uri = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
      "apiKey": ApiConstants.apiKey,
      "sources": sourceId,
      "q": q,
      "page": "$page",
      "pageSize": "$pageSize",
    });
    try {
      var response = await http.get(uri);
      var json = jsonDecode(response.body);
      return NewsResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}