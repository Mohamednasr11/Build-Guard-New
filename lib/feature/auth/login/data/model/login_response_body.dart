import 'package:freezed_annotation/freezed_annotation.dart';
part 'login_response_body.g.dart';
@JsonSerializable()
class LoginResponseBody {
  String? message;

  LoginResponseBody({this.message});

  factory LoginResponseBody.fromJson(Map<String, dynamic> json) {
    return _$LoginResponseBodyFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$LoginResponseBodyToJson(this);
  }
}
