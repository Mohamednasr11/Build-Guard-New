import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';

class CustomTextFiled extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final IconData? suffixIcon;
  final TextInputType keyboardType;
  final bool readOnlyType;

  final bool isPassword;
  final String? Function(String?)? validator;
  final Color? myColor;
  const CustomTextFiled({
    super.key,
    required this.hintText,
    this.suffixIcon,
    required this.keyboardType,
    this.readOnlyType=false,

    this.isPassword = false,
    this.validator,
    this.myColor,
    this.controller,
  });
  @override
  State<CustomTextFiled> createState() => _CustomTextFiledState();
}

class _CustomTextFiledState extends State<CustomTextFiled> {
  bool _isHidden = true;

  String? _errorText;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.065,
          child: TextFormField(
            controller: widget.controller,
            style: TextStyle(
              color: AppColors.primaryColor, // لون النص المكتوب
              fontSize: 14,
              fontFamily: "Inter",
            ),
            validator: (value) {
              final result = widget.validator?.call(value);
              setState(() => _errorText = result);
              return result;
            },

            //controller: controller,
            readOnly: widget.readOnlyType,
            keyboardType: widget.keyboardType,
            obscureText: widget.isPassword ? _isHidden : false,
            decoration: InputDecoration(
              errorStyle: const TextStyle(height: 0, fontSize: 0),
              hintText: widget.hintText,

              hintStyle: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                fontFamily: "Inter",
                color: const Color(0xFF797979),
              ),

              suffixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        _isHidden ? Icons.visibility_off : Icons.visibility,
                        color: const Color(0xff797979),
                      ),
                      onPressed: () {
                        setState(() {
                          _isHidden = !_isHidden;
                        });
                      },
                    )
                  : widget.suffixIcon != null
                  ? Icon(widget.suffixIcon, color: const Color(0xff797979))
                  : null,

              enabledBorder: outlineInputBorder(),
              focusedBorder: outlineInputBorder(),
              errorBorder: errorBorder(),
              focusedErrorBorder: errorBorder(),
            ),
          ),
        ),
        if (_errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4.0, left: 4.0),
            child: Text(
              _errorText!,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  OutlineInputBorder outlineInputBorder() {
    return const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(8)),
      borderSide: BorderSide(color: Color(0xff797979), width: 1.8),
    );
  }

  OutlineInputBorder errorBorder() {
    return const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(8)),
      borderSide: BorderSide(color: Colors.red, width: 1.8),
    );
  }
}
