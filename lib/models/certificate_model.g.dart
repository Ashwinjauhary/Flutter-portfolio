// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'certificate_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Certificate _$CertificateFromJson(Map<String, dynamic> json) => Certificate(
      id: json['id'] as String,
      title: json['title'] as String,
      issuer: json['issuer'] as String,
      date: json['date'] as String,
      image: json['image'] as String,
      credentialUrl: json['credentialUrl'] as String,
      skills:
          (json['skills'] as List<dynamic>).map((e) => e as String).toList(),
      description: json['description'] as String,
    );

Map<String, dynamic> _$CertificateToJson(Certificate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'issuer': instance.issuer,
      'date': instance.date,
      'image': instance.image,
      'credentialUrl': instance.credentialUrl,
      'skills': instance.skills,
      'description': instance.description,
    };
