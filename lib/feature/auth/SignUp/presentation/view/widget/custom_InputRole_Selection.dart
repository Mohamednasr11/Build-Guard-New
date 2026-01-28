
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/sign_upRole_election.dart';
import 'package:flutter/material.dart';

class CustomInputRoleSelection extends StatelessWidget {
  const CustomInputRoleSelection({super.key, required this.onSaved});

  final FormFieldSetter<String> onSaved;

  @override
  Widget build(BuildContext context) {
    return SignUpRoleSelection(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please select a role';
        }
        return null;
      },
      onSaved: onSaved, // 👈 نبعتها لفوق
    );
  }
}
