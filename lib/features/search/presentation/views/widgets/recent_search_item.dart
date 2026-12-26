import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/features/search/domain/entities/recent_search_entity.dart';

class RecentSearchItem extends StatelessWidget {
  const RecentSearchItem({
    super.key,
    required this.recentSearch,
    required this.onTap,
    required this.onDelete,
  });

  final RecentSearchEntity recentSearch;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8.r),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Row(
                children: [
                  SvgPicture.asset(
                    Assets.assetsImagesIconsLocationIcon,
                    width: 20.r,
                    height: 20.r,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      recentSearch.query,
                      style: AppTextStyles.regular12.copyWith(
                        color: AppColors.kFontPrimaryColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        IconButton(
          onPressed: onDelete,
          padding: EdgeInsets.all(4.r),
          constraints: BoxConstraints(
            minWidth: 32.r,
            minHeight: 32.r,
          ),
          visualDensity: VisualDensity.compact,
          tooltip: 'Delete recent search',
          icon: SvgPicture.asset(
            Assets.assetsImagesIconsSearchDeleteIcon,
            width: 20.r,
            height: 20.r,
          ),
        ),
      ],
    );
  }
}
