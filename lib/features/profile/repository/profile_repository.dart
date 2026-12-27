import 'package:socker/features/profile/model/profile_model.dart';

abstract class ProfileRepository {
  Future<ProfileModel> getProfile({bool forceRefresh = false});
}
