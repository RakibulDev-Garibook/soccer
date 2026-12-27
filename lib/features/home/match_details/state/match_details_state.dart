import 'package:socker/features/home/match_details/model/match_details_model.dart';

class MatchDetailsState {
  const MatchDetailsState({
    required this.details,
    this.lastUpdatedAt,
  });

  final MatchDetailsModel details;
  final DateTime? lastUpdatedAt;
}
