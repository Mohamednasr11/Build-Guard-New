import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';

class CustomRowLogin extends StatefulWidget {
   CustomRowLogin({super.key, this.onRememberMeChanged});

  void Function()? onRememberMeChanged;

  @override
  State<CustomRowLogin> createState() => _CustomRowLoginState();
}

class _CustomRowLoginState extends State<CustomRowLogin> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            setState(() {
              isChecked = !isChecked;
            });
          },
          icon: Icon(
            isChecked ? Icons.check_box : Icons.check_box_outline_blank,
            color: isChecked ? Colors.green : Color(0xff121212),
          ),
        ),
        SizedBox(width: 8),
        Text(
          "Remember me",
          style: TextStyle(
            color: AppColors.textColorTitle,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        Spacer(),
        InkWell(
          onTap: widget.onRememberMeChanged,
          child: Text(
            "Forgot Password?",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
