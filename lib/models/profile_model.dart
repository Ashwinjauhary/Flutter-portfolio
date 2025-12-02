import 'package:json_annotation/json_annotation.dart';

part 'profile_model.g.dart';

@JsonSerializable()
class Profile {
  final String name;
  final String title;
  final String tagline;
  final String photo;
  final String resume;
  final String location;
  final String email;
  final String phone;
  final String github;
  final String linkedin;
  final String about;
  final List<Education> education;
  final List<String> hobbies;
  final List<String> businessGoals;
  final List<String> investmentGoals;

  Profile({
    required this.name,
    required this.title,
    required this.tagline,
    required this.photo,
    required this.resume,
    required this.location,
    required this.email,
    required this.phone,
    required this.github,
    required this.linkedin,
    required this.about,
    required this.education,
    required this.hobbies,
    required this.businessGoals,
    required this.investmentGoals,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileToJson(this);
}

@JsonSerializable()
class Education {
  final String degree;
  final String institution;
  final String period;
  final String description;

  Education({
    required this.degree,
    required this.institution,
    required this.period,
    required this.description,
  });

  factory Education.fromJson(Map<String, dynamic> json) => _$EducationFromJson(json);
  Map<String, dynamic> toJson() => _$EducationToJson(this);
}
