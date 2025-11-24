// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'github.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Github _$GithubFromJson(Map<String, dynamic> json) => Github(
  id: (json['id'] as num?)?.toInt(),
  login: json['login'] as String?,
  node_id: json['node_id'] as String?,
  avatar_url: json['avatar_url'] as String?,
  html_url: json['html_url'] as String?,
);

Map<String, dynamic> _$GithubToJson(Github instance) => <String, dynamic>{
  'id': instance.id,
  'login': instance.login,
  'node_id': instance.node_id,
  'avatar_url': instance.avatar_url,
  'html_url': instance.html_url,
};
