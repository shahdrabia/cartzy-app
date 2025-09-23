import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/home/data/api/home_api.dart';
import 'package:cartzy_app/feature/home/data/model/response/home_response_model.dart';
import 'package:cartzy_app/feature/home/data/repo/data_source/home_data_scource_contract.dart';


class HomeDataSourceImpl implements HomeDataSourceContract {
  HomeDataSourceImpl(this._api);
  final HomeApi _api;

  @override
  Future<NetworkResult<List<HomeResponseModel>>> getCategory() => _api.getcategory();
}
HomeDataSourceContract injectableHomeDataSource() =>
    HomeDataSourceImpl(HomeApi.instance);
