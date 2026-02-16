import 'package:build_guard/feature/ChatProvider/presentation/widgets/file_bubble_chat.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/image_bubble_chat.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/location_bubble.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/text_bubble_chat.dart';
import 'package:build_guard/feature/ChatProvider/viewmodel/message_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatBubble extends StatelessWidget {
  final MessageViewModel viewModel;

  const ChatBubble({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: viewModel.messageAlignment,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 16.w),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.7,
        ),
        child: viewModel.isFile
            ? FileBubbleChat(viewModel: viewModel)
            : viewModel.isImage
            ? ImageBubbleChat(viewModel: viewModel)
            : viewModel.isLocation
            ? LocationBubbleChat(viewModel: viewModel)
            : TextBubbleChat(viewModel: viewModel),
      ),
    );
  }
}
