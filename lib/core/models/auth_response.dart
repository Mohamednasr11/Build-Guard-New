import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_model.dart';

part 'auth_response.g.dart';

@JsonSerializable()
class AuthResponse {
  final String? message;
  final String? token;
  final bool? isVerified;
  final bool? isActive;
  final String? profilePictureUrl; // أضفنا هذا الحقل لاستلام الرابط المباشر

  // شيلنا الـ JsonKey من هنا عشان هنتعامل معاها يدوياً في دالة fromJson
  @JsonKey(includeFromJson: false, includeToJson: false)
  UserModel? user;

  AuthResponse({
    this.message,
    this.token,
    this.user,
    this.isVerified,
    this.isActive,
    this.profilePictureUrl,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    final response = _$AuthResponseFromJson(json);

    UserModel? extractedUser;

    if (json['user'] != null && json['user'] is Map<String, dynamic>) {
      extractedUser = UserModel.fromJson(json['user'] as Map<String, dynamic>);
    }
    else if (json['userId'] != null || json['email'] != null) {
      extractedUser = UserModel.fromJson(json);
    }

    // نربط اليوزر بالـ Response
    response.user = extractedUser;

    return response;
  }

  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}