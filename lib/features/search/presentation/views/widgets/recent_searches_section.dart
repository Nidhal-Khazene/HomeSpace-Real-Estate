import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';
import 'package:home_space/features/search/presentation/views/widgets/recent_search_item.dart';

class RecentSearchesSection extends StatelessWidget {
  const RecentSearchesSection({
    super.key,
    required this.recentSearches,
    required this.onRecentSearchTap,
    required this.onRecentSearchDelete,
  });

  final List<RecentSearchEntity> recentSearches;
  final ValueChanged<RecentSearchEntity> onRecentSearchTap;
  final ValueChanged<RecentSearchEntity> onRecentSearchDelete;

  @override
  Widget build(BuildContext context) {
    if (recentSearches.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListView.builder(
      padding: EdgeInsets.zero,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: recentSearches.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Text(
              'Recent Searches',
              style: AppTextStyles.medium16.copyWith(
                color: AppColors.kFontPrimaryColor,
              ),
            ),
          );
        }

        final item = recentSearches[index - 1];
        return RecentSearchItem(
          recentSearch: item,
          onTap: () => onRecentSearchTap(item),
          onDelete: () => onRecentSearchDelete(item),
        );
      },
    );
  }
}
