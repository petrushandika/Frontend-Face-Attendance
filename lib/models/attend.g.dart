// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attend.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendLog _$AttendLogFromJson(Map<String, dynamic> json) => _AttendLog(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  userName: json['user_name'] as String,
  status: json['status'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$AttendLogToJson(_AttendLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'status': instance.status,
      'created_at': instance.createdAt.toIso8601String(),
    };
