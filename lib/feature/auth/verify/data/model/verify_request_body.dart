import 'package:freezed_annotation/freezed_annotation.dart';
part 'verify_request_body.g.dart';
@JsonSerializable()
class VerifyRequestBody {
  final String token;

  const VerifyRequestBody({required this.token});

  Map<String, dynamic> toJson() => {'token': token};
}
