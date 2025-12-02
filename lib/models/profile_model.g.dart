// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Profile _$ProfileFromJson(Map<String, dynamic> json) => Profile(
      name: json['name'] as String,
      title: json['title'] as String,
      tagline: json['tagline'] as String,
      photo: json['photo'] as String,
      resume: json['resume'] as String,
      location: json['location'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      github: json['github'] as String,
      linkedin: json['linkedin'] as String,
      about: json['about'] as String,
      education: (json['education'] as List<dynamic>)
          .map((e) => Education.fromJson(e as Map<String, dynamic>))
          .toList(),
      hobbies:
          (json['hobbies'] as List<dynamic>).map((e) => e as String).toList(),
      businessGoals: (json['businessGoals'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      investmentGoals: (json['investmentGoals'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ProfileToJson(Profile instance) => <String, dynamic>{
      'name': instance.name,
      'title': instance.title,
      'tagline': instance.tagline,
      'photo': instance.photo,
      'resume': instance.resume,
      'location': instance.location,
      'email': instance.email,
      'phone': instance.phone,
      'github': instance.github,
      'linkedin': instance.linkedin,
      'about': instance.about,
      'education': instance.education,
      'hobbies': instance.hobbies,
      'businessGoals': instance.businessGoals,
      'investmentGoals': instance.investmentGoals,
    };

Education _$EducationFromJson(Map<String, dynamic> json) => Education(
      degree: json['degree'] as String,
      institution: json['institution'] as String,
      period: json['period'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$EducationToJson(Education instance) => <String, dynamic>{
      'degree': instance.degree,
      'institution': instance.institution,
      'period': instance.period,
      'description': instance.description,
    };
