import 'package:flutter/material.dart';
import 'package:mysivi/const/app_colors.dart';
import 'package:mysivi/model/chat_message_model.dart';
import 'package:mysivi/model/user_model.dart';

class MessageBubbleWidget extends StatelessWidget {
  final ChatMessageModel message;
  final UserModel user;

  const MessageBubbleWidget({
    super.key,
    required this.message,
    required this.user,
  });

  String _formatTime(DateTime timestamp) {
    int hour = timestamp.hour;
    String period = hour >= 12 ? 'PM' : 'AM';
    hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    String minute = timestamp.minute.toString().padLeft(2, '0');
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: message.isSender
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: message.isSender
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 RECEIVER AVATAR
              if (!message.isSender) ...[
                _gradientAvatar(
                  initial: user.name[0].toUpperCase(),
                  colors: const [
                    AppColors.receiverTop,
                    AppColors.receiverBottom,
                  ],
                ),
                const SizedBox(width: 8),
              ],

              /// 🔹 MESSAGE BUBBLE
              Flexible(
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.65,
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
             decoration: BoxDecoration(
  color: message.isSender
      ? AppColors.primary
      : AppColors.receiverBubble,
  borderRadius: BorderRadius.only(
    topLeft: Radius.circular(
        message.isSender ? 20 : 6), // 👈 quote effect
    topRight: Radius.circular(
        message.isSender ? 6 : 20), // 👈 quote effect
    bottomLeft: const Radius.circular(20),
    bottomRight: const Radius.circular(20),
  ),
),

                  child: Text(
                    message.text,
                    style: TextStyle(
                      color: message.isSender
                          ? Colors.white
                          : AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              /// 🔹 SENDER AVATAR
              if (message.isSender) ...[
                const SizedBox(width: 8),
                _gradientAvatar(
                  initial: 'Y',
                  colors: const [
                    AppColors.senderTop,
                    AppColors.senderBottom,
                  ],
                ),
              ],
            ],
          ),

          /// 🔹 TIME
          Padding(
            padding: EdgeInsets.only(
              left: message.isSender ? 0 : 52,
              right: message.isSender ? 52 : 0,
              top: 4,
            ),
            child: Text(
              _formatTime(message.timestamp),
              style: TextStyle(
                color: AppColors.textSecondary.withOpacity(0.6),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 Reusable Gradient Avatar
  Widget _gradientAvatar({
    required String initial,
    required List<Color> colors,
  }) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors,
        ),
      ),
      child: Center(
        child: Text(
          initial,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
