import 'package:json_annotation/json_annotation.dart';

part 'certificate_model.g.dart';

@JsonSerializable()
class Certificate {
  final String id;
  final String title;
  final String issuer;
  final String date;
  final String image;
  final String credentialUrl;
  final List<String> skills;
  final String description;

  Certificate({
    required this.id,
    required this.title,
    required this.issuer,
    required this.date,
    required this.image,
    required this.credentialUrl,
    required this.skills,
    required this.description,
  });

  factory Certificate.fromJson(Map<String, dynamic> json) => _$CertificateFromJson(json);
  Map<String, dynamic> toJson() => _$CertificateToJson(this);
}
