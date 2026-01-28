import 'package:flutter/material.dart';

class SignUpRoleSelection extends FormField<String> {
  SignUpRoleSelection({
    super.key,
    String? initialValue,
    FormFieldSetter<String>? onSaved,
    FormFieldValidator<String>? validator,
    ValueChanged<String?>? onChanged,
  }) : super(
         initialValue: initialValue,
         validator: validator,
         onSaved: onSaved,
         builder: (FormFieldState<String> state) {
           final Map<String, String> roleImages = {
             "Citizen": "assets/images/citizen.png",
             "Service Provider": "assets/images/provider.png",
             "Government Entity": "assets/images/government.png",
           };

           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               ...roleImages.entries.map((entry) {
                 final bool isSelected = state.value == entry.key;

                 return GestureDetector(
                   onTap: () {
                     state.didChange(entry.key);
                     if (onChanged != null) {
                       onChanged(entry.key);
                     }
                   },
                   child: Container(
                     margin: const EdgeInsets.symmetric(vertical: 8),
                     padding: const EdgeInsets.all(16),
                     decoration: BoxDecoration(
                       color: isSelected
                           ? const Color(0xFF013958)
                           : const Color(0xffE0E0E0),
                       borderRadius: BorderRadius.circular(10),
                       border: Border.all(
                         color: isSelected
                             ? const Color(0xFF013958)
                             : Colors.grey,
                         width: 1.2,
                       ),
                     ),
                     child: Row(
                       children: [
                         Image.asset(
                           entry.value,
                           width: 30,
                           height: 30,
                           color: isSelected
                               ? Colors.white
                               : const Color(0xFF797979),
                         ),
                         const SizedBox(width: 8),
                         Text(
                           entry.key,
                           style: TextStyle(
                             fontSize: 18,
                             fontWeight: FontWeight.w700,
                             letterSpacing: 0.3,
                             color: isSelected
                                 ? Colors.white
                                 : const Color(0xFF797979),
                           ),
                         ),
                       ],
                     ),
                   ),
                 );
               }),

               /// Error Message
               if (state.hasError)
                 Padding(
                   padding: const EdgeInsets.only(top: 6, left: 4),
                   child: Text(
                     state.errorText!,
                     style: const TextStyle(color: Colors.red, fontSize: 12),
                   ),
                 ),
             ],
           );
         },
       );
}
