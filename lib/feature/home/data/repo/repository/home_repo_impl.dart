import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/home/data/model/response/home_response_model.dart';
import 'package:cartzy_app/feature/home/data/repo/data_source/home_data_scource_contract.dart';
import 'package:cartzy_app/feature/home/data/repo/data_source/home_data_source_impl.dart';
import 'package:cartzy_app/feature/home/data/repo/repository/home_repo_contract.dart';

class HomeRepositoryImpl implements HomeRepositoryContract {
  const HomeRepositoryImpl(this._dataSource);
  final HomeDataSourceContract _dataSource;

  @override
  Future<NetworkResult<List<HomeResponseModel>>> getCategory() =>
      _dataSource.getCategory();
}

HomeRepositoryContract injectableHomeRepository() => HomeRepositoryImpl(injectableHomeDataSource());
