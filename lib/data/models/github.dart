import 'package:json_annotation/json_annotation.dart';

part 'github.g.dart';

@JsonSerializable()
class Github {
  final int? id;
  final String? login;
  final String? node_id;
  final String? avatar_url;
  final String? html_url;

  Github({
    this.id,
    this.login,
    this.node_id,
    this.avatar_url,
    this.html_url,
  });

  factory Github.fromJson(Map<String, dynamic> json) => _$GithubFromJson(json);
  Map<String, dynamic> toJson() => _$GithubToJson(this);
}
