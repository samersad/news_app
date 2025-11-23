// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../api/api_manger.dart' as _i339;
import '../data/repository/news/data_source/remote/impl/news_remote_data_source_impl.dart'
    as _i552;
import '../data/repository/news/data_source/remote/news_remote_data_source.dart'
    as _i319;
import '../data/repository/news/repository/impl/news_repository_ipml.dart'
    as _i234;
import '../data/repository/news/repository/news_repository.dart' as _i912;
import '../data/repository/sources/data_sources/local/impl/source_local_data_impl.dart'
    as _i862;
import '../data/repository/sources/data_sources/local/source_local_data_source.dart'
    as _i316;
import '../data/repository/sources/data_sources/remote/impl/source_remote_data_impl.dart'
    as _i48;
import '../data/repository/sources/data_sources/remote/source_remote_data_source.dart'
    as _i567;
import '../data/repository/sources/repository/impl/sourec_repository_ipml.dart'
    as _i563;
import '../data/repository/sources/repository/source_repository.dart' as _i522;
import '../home/category_details/cubit/category_view_model.dart' as _i387;
import '../home/news/cubit/news_view_model.dart' as _i566;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i339.ApiManger>(() => _i339.ApiManger());
    gh.factory<_i567.SourceRemoteDataSource>(() =>
        _i48.SourceRemoteDataSourceImpl(apiManger: gh<_i339.ApiManger>()));
    gh.factory<_i316.SourceLocalDataSource>(
        () => _i862.SourceLocalDataSourceImpl());
    gh.factory<_i319.NewsRemoteDataSource>(
        () => _i552.NewsRemoteDataSourceImpl(apiManger: gh<_i339.ApiManger>()));
    gh.factory<_i522.SourceRepository>(() => _i563.SourceRepositoryImpl(
          remoteDataSource: gh<_i567.SourceRemoteDataSource>(),
          localDataSource: gh<_i316.SourceLocalDataSource>(),
        ));
    gh.factory<_i912.NewsRepository>(() => _i234.NewsRepositoryIpml(
        remoteDataSource: gh<_i319.NewsRemoteDataSource>()));
    gh.factory<_i387.CategoryViewModel>(() => _i387.CategoryViewModel(
        sourceRepository: gh<_i522.SourceRepository>()));
    gh.factory<_i566.NewsViewModel>(
        () => _i566.NewsViewModel(newsRepository: gh<_i912.NewsRepository>()));
    return this;
  }
}
