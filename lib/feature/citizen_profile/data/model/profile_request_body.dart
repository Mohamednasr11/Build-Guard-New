import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_request_body.g.dart';

@JsonSerializable()
class ProfileRequestBody {
  final String? image;
  final String? fullName;
  final String? email;
  final String? password;
  final String? phoneNumber;


  const ProfileRequestBody({
    this.image,
    this.fullName,
    this.email,
    this.password,
    this.phoneNumber,
  });
  factory ProfileRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ProfileRequestBodyFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileRequestBodyToJson(this);
}
