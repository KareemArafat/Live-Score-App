import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/core/api/api_service.dart';
import 'package:live_score_app/features/search/data/models/search_result_model.dart';

abstract class SearchRemoteDataSource {
  Future<SearchResultModel> search({required String keyword});
}

class SearchRemoteDataSourceImpl extends SearchRemoteDataSource {
  final ApiServices apiServices;

  SearchRemoteDataSourceImpl(this.apiServices);

  @override
  Future<SearchResultModel> search({required String keyword}) async {
    var result = await apiServices.get(
      endPoint: ApiConst.searchEndPoint(keyword),
    );

    return SearchResultModel.fromJson(result);
  }
}
