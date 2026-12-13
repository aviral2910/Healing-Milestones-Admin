import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dashboard_repository.dart';
import '../../support_chats/data/support_chats_repository.dart';

final actionHubStatsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final dashRepo = ref.watch(dashboardRepositoryProvider);
  final queues = await dashRepo.getDashboardQueues();
  
  final supportChatsRepo = ref.watch(supportChatsRepositoryProvider);
  final chatsResult = await supportChatsRepo.getSupportChatsStream().first;
  int unreadSupportChats = 0;
  for (var chat in chatsResult) {
    if ((chat.unreadCount['admin'] ?? 0) > 0) unreadSupportChats++;
  }
  
  // also grab totals for "Total Users" in the user management card
  final totals = await dashRepo.getGrowthTotals();
  
  return {
    'queues': queues['queues'],
    'totals': totals['totals'],
    'activeSupportChats': chatsResult.length,
    'unreadSupportChats': unreadSupportChats,
  };
});

final platformGrowthStatsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final dashRepo = ref.watch(dashboardRepositoryProvider);
  return await dashRepo.getGrowthTotals();
});

final engagementStatsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final dashRepo = ref.watch(dashboardRepositoryProvider);
  return await dashRepo.getEngagementHistory();
});
