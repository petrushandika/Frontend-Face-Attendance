import 'package:freezed_annotation/freezed_annotation.dart';

part 'attend.freezed.dart';
part 'attend.g.dart';

@freezed
abstract class AttendLog with _$AttendLog {
  const factory AttendLog({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'user_name') required String userName,
    required String status,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _AttendLog;

  factory AttendLog.fromJson(Map<String, dynamic> json) =>
      _$AttendLogFromJson(json);
}
