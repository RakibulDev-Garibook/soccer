import 'package:socker/features/profile/model/profile_model.dart';

class ProfileState {
  const ProfileState({
    required this.profile,
    this.lastUpdatedAt,
  });

  final ProfileModel profile;
  final DateTime? lastUpdatedAt;
}
