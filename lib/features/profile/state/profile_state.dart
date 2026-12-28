import 'package:socker/features/profile/model/profile_model.dart';

class ProfileState {
  final ProfileModel profile;
  final DateTime? lastUpdatedAt;

  const ProfileState({
    required this.profile,
    this.lastUpdatedAt,
  });

}
