// import 'package:flutter/material.dart';
// import 'package:mysivi/const/app_colors.dart';
// import 'package:mysivi/const/app_constants.dart';
// import 'package:provider/provider.dart';
// import '../providers/user_provider.dart';
// import 'chat_view.dart';

// class ChatHistoryView extends StatelessWidget {
//   final ScrollController scrollController;

//   const ChatHistoryView({
//     Key? key,
//     required this.scrollController,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<UserProvider>(
//       builder: (context, userProvider, child) {
//         return ListView.builder(
//           controller: scrollController,
//           padding: const EdgeInsets.all(AppConstants.paddingMedium),
//           itemCount: userProvider.chatHistory.length,
//           itemBuilder: (context, index) {
//             final item = userProvider.chatHistory[index];
//             return Card(
//               color: Colors.white,
//               margin: const EdgeInsets.only(bottom: 12),
//               elevation: AppConstants.cardElevation,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(AppConstants.borderRadius),
//                 side: const BorderSide(color: AppColors.border),
//               ),
//               child: ListTile(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => ChatView(user: item.user),
//                     ),
//                   );
//                 },
//                 leading: CircleAvatar(
//                   backgroundColor: AppColors.chatAvatarGreen,
//                   child: Text(
//                     item.user.name[0].toUpperCase(),
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 title: Text(
//                   item.user.name,
//                   style: TextStyle(
//                     fontWeight: item.hasUnread ? FontWeight.w700 : FontWeight.w600,
//                   ),
//                 ),
//                 subtitle: Text(
//                   item.lastMessage,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     color: item.hasUnread ? AppColors.textPrimary : AppColors.textSecondary,
//                     fontWeight: item.hasUnread ? FontWeight.w500 : FontWeight.normal,
//                   ),
//                 ),
//                 trailing: SizedBox(
//                   width: 60,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         item.time,
//                         style: TextStyle(
//                           color: item.hasUnread ? AppColors.primary : AppColors.textHint,
//                           fontSize: 12,
//                           fontWeight: item.hasUnread ? FontWeight.w600 : FontWeight.normal,
//                         ),
//                       ),
//                       if (item.hasUnread && (item.unreadCount ?? 0) > 0) ...[
//                         const SizedBox(height: 4),
//                         Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                           decoration: BoxDecoration(
//                             color: AppColors.primary,
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           constraints: const BoxConstraints(
//                             minWidth: 20,
//                             minHeight: 20,
//                           ),
//                           child: Center(
//                             child: Text(
//                               (item.unreadCount ?? 0).toString(),
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 11,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:mysivi/const/app_colors.dart';
import 'package:mysivi/const/app_constants.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'chat_view.dart';

class ChatHistoryView extends StatelessWidget {
  final ScrollController scrollController;

  const ChatHistoryView({
    Key? key,
    required this.scrollController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          itemCount: userProvider.chatHistory.length,
          itemBuilder: (context, index) {
            final item = userProvider.chatHistory[index];
            final unreadCount = item.unreadCount ?? 0;
            
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              elevation: AppConstants.cardElevation,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                side: const BorderSide(color: AppColors.border),
              ),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatView(user: item.user),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      // Avatar
                      CircleAvatar(
                        backgroundColor: Colors.green,
                        radius: 24,
                        child: Text(
                          item.user.name[0].toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      
                      // Name and Message
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.user.name,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: item.hasUnread ? FontWeight.w700 : FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.lastMessage,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                color: item.hasUnread ? AppColors.textPrimary : AppColors.textSecondary,
                                fontWeight: item.hasUnread ? FontWeight.w500 : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(width: 8),
                      
                      // Time and Unread Badge
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            item.time,
                            style: TextStyle(
                              color: item.hasUnread ? AppColors.primary : AppColors.textHint,
                              fontSize: 12,
                              fontWeight: item.hasUnread ? FontWeight.w600 : FontWeight.normal,
                            ),
                          ),
                          if (item.hasUnread && unreadCount > 0) ...[
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 22,
                                minHeight: 22,
                              ),
                              child: Center(
                                child: Text(
                                  unreadCount > 99 ? '99+' : unreadCount.toString(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}