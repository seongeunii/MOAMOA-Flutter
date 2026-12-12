import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/current_group.dart';
import '../providers/group_providers.dart';
import '../viewmodels/group_display.dart';
import '../widgets/group_design.dart';
import '../widgets/group_icon.dart';

/// 모임 쉘 안에 표시하는 홈 콘텐츠입니다.
class GroupHomePage extends ConsumerWidget {
  const GroupHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(
      groupProvider.select((state) => state.currentGroup),
    );
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: current == null
          ? const Text('내 모임 목록에서 모임을 선택해주세요.', style: GroupDesign.body)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text('구성원', style: GroupDesign.heading),
                    ),
                    Tooltip(
                      message: '구성원 목록',
                      child: TextButton(
                        onPressed: () =>
                            context.push('/groups/${current.group.id}/members'),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '전체 보기',
                              style: GroupDesign.sub.copyWith(
                                color: GroupDesign.secondary,
                              ),
                            ),
                            const SizedBox(width: 2),
                            const GroupIcon(
                              'chevron',
                              size: 14,
                              color: GroupDesign.secondary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: GroupDesign.fill,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                          color: GroupDesign.tint,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: GroupIcon(
                            'users',
                            size: 18,
                            color: GroupDesign.blue,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        current.group.memberCountText ?? '구성원',
                        style: GroupDesign.sub.copyWith(
                          fontWeight: FontWeight.w600,
                          color: current.canViewInviteCode
                              ? GroupDesign.blue
                              : GroupDesign.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
