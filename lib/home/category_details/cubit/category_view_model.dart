import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/api/api_manger.dart';
import 'package:news_app/data/repository/sources/data_sources/local/source_local_data_source.dart';
import 'package:news_app/data/repository/sources/data_sources/remote/impl/source_remote_data_impl.dart';
import 'package:news_app/data/repository/sources/data_sources/remote/source_remote_data_source.dart';
import 'package:news_app/data/repository/sources/repository/impl/sourec_repository_ipml.dart';
import 'package:news_app/data/repository/sources/repository/source_repository.dart';
import 'package:news_app/model/SourceResponse.dart';
import 'category_states.dart';
@injectable
class CategoryViewModel extends Cubit<CategoryState>{
   SourceRepository sourceRepository;

  CategoryViewModel({required this.sourceRepository}):super(CategoryLoadingState());
  List<Source>? sourcesList;
  String? errorMessage;
  int selectedIndex=0;
  Future<void> getSources({required String categoryId}) async {
    try{
      emit(CategoryLoadingState());
    var response= await sourceRepository.getSources(categoryId: categoryId);
      if (response.status=="error") {
        emit(CategoryErrorState());
        errorMessage=response.message!;
      }
     else if (response.status=="ok") {
        emit(CategorySuccessState());
      sourcesList=response.sources!;
      }
    }catch(e){
      emit(CategoryErrorState());
      errorMessage=e.toString();
    }
  }
  void changeSelectedIndex(int index){
    selectedIndex=index;
    emit(ChangeSelectedIndexState());
  }
}