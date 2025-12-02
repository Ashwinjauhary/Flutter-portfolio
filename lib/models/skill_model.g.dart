// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Skill _$SkillFromJson(Map<String, dynamic> json) => Skill(
      name: json['name'] as String,
      percentage: (json['percentage'] as num).toInt(),
      category: $enumDecode(_$SkillCategoryEnumMap, json['category']),
      icon: json['icon'] as String,
      keywords:
          (json['keywords'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$SkillToJson(Skill instance) => <String, dynamic>{
      'name': instance.name,
      'percentage': instance.percentage,
      'category': _$SkillCategoryEnumMap[instance.category]!,
      'icon': instance.icon,
      'keywords': instance.keywords,
    };

const _$SkillCategoryEnumMap = {
  SkillCategory.frontend: 'frontend',
  SkillCategory.backend: 'backend',
  SkillCategory.language: 'language',
  SkillCategory.tool: 'tool',
  SkillCategory.softSkill: 'soft-skill',
};
