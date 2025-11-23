import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/api/api_manger.dart';
import 'package:news_app/data/repository/news/data_source/remote/impl/news_remote_data_source_impl.dart';
import 'package:news_app/data/repository/news/data_source/remote/news_remote_data_source.dart';
import 'package:news_app/data/repository/news/repository/impl/news_repository_ipml.dart';
import 'package:news_app/data/repository/news/repository/news_repository.dart';
import 'package:news_app/home/news/cubit/news_states.dart';
@injectable

class NewsViewModel extends Cubit<NewsStates> {
   NewsRepository newsRepository;


  NewsViewModel({required this.newsRepository}) : super(NewsInitialState());

  Future<void> getNewsBySourceId({
    required String sourceId,
    String q = "",
    int page = 1,
    int pageSize = 20,
  }) async {
    emit(NewsLoadingState());
    try {
      final response = await newsRepository.getNewsBySourceId(
        sourceId,
      );

      if (response.status == "error") {
        emit(NewsErrorState(errorMessage:response.message!));
      } else {
        emit(NewsSuccessState(newsList: response.articles ?? []));
      }
    } catch (e) {
      emit(NewsErrorState(errorMessage:e.toString()));
    }
  }
}
