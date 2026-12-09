import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/core/api/api_service.dart';
import 'package:live_score_app/features/coaches/data/models/coach_profile_model.dart';

abstract class CoachRemoteDataSource {
  Future<CoachProfileModel> getCoachProfile({required int coachId});
}

class CoachRemoteDataSourceImpl extends CoachRemoteDataSource {
  final ApiServices _apiServices;
  CoachRemoteDataSourceImpl(this._apiServices);

  @override
  Future<CoachProfileModel> getCoachProfile({required int coachId}) async {
    final response = await _apiServices.get(
      endPoint: ApiConst.playerProfileEndPoint(coachId),
    );
    return CoachProfileModel.fromJson(response);
  }
}
