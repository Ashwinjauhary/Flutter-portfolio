// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Project _$ProjectFromJson(Map<String, dynamic> json) => Project(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      image: json['image'] as String,
      techStack:
          (json['techStack'] as List<dynamic>).map((e) => e as String).toList(),
      githubUrl: json['githubUrl'] as String,
      liveUrl: json['liveUrl'] as String,
      status: $enumDecode(_$ProjectStatusEnumMap, json['status']),
      category: json['category'] as String,
      features:
          (json['features'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ProjectToJson(Project instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'techStack': instance.techStack,
      'githubUrl': instance.githubUrl,
      'liveUrl': instance.liveUrl,
      'status': _$ProjectStatusEnumMap[instance.status]!,
      'category': instance.category,
      'features': instance.features,
    };

const _$ProjectStatusEnumMap = {
  ProjectStatus.completed: 'completed',
  ProjectStatus.inProgress: 'in-progress',
  ProjectStatus.planned: 'planned',
};
