import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/search/presentation/manager/search_cubit/search_cubit.dart';

class SearchErrorView extends StatelessWidget {
  const SearchErrorView({
    super.key,
    required this.errMessage,
    this.onRetry,
  });

  final String errMessage;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            errMessage,
            style: AppTextStyles.regular12.copyWith(
              color: AppColors.kFontSecondaryColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          OutlinedButton(
            onPressed:
                onRetry ??
                () {
                  context.read<SearchCubit>().loadRecentSearches();
                },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.kMediumPrimaryColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
            ),
            child: Text(
              'Retry',
              style: AppTextStyles.regular12.copyWith(
                color: AppColors.kMediumPrimaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
