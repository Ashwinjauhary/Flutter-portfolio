import 'package:json_annotation/json_annotation.dart';

part 'project_model.g.dart';

@JsonSerializable()
class Project {
  final String id;
  final String title;
  final String description;
  final String image;
  final List<String> techStack;
  final String githubUrl;
  final String liveUrl;
  final ProjectStatus status;
  final String category;
  final List<String> features;

  Project({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.techStack,
    required this.githubUrl,
    required this.liveUrl,
    required this.status,
    required this.category,
    required this.features,
  });

  factory Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);
  Map<String, dynamic> toJson() => _$ProjectToJson(this);
}

enum ProjectStatus {
  @JsonValue('completed')
  completed,
  @JsonValue('in-progress')
  inProgress,
  @JsonValue('planned')
  planned
}
