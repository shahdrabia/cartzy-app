import 'package:cartzy_app/core/network/network.dart';
import 'package:cartzy_app/feature/home/data/model/response/home_response_model.dart';


abstract class HomeDataSourceContract {
  Future<NetworkResult<List<HomeResponseModel>>> getCategory();
}
