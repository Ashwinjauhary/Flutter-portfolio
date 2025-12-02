import 'package:json_annotation/json_annotation.dart';

part 'skill_model.g.dart';

@JsonSerializable()
class Skill {
  final String name;
  final int percentage;
  final SkillCategory category;
  final String icon;
  final List<String> keywords;

  Skill({
    required this.name,
    required this.percentage,
    required this.category,
    required this.icon,
    required this.keywords,
  });

  factory Skill.fromJson(Map<String, dynamic> json) => _$SkillFromJson(json);
  Map<String, dynamic> toJson() => _$SkillToJson(this);
}

enum SkillCategory {
  @JsonValue('frontend')
  frontend,
  @JsonValue('backend')
  backend,
  @JsonValue('language')
  language,
  @JsonValue('tool')
  tool,
  @JsonValue('soft-skill')
  softSkill
}
