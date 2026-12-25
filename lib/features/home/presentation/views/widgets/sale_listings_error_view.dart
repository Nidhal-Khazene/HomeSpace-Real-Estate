import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/home/presentation/manager/get_sale_listings_cubit/get_sale_listings_cubit.dart';

class SaleListingsErrorView extends StatelessWidget {
  const SaleListingsErrorView({super.key, required this.errMessage});

  final String errMessage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40.h),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              errMessage,
              style: AppTextStyles.regular12,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            OutlinedButton(
              onPressed: () {
                context.read<GetSaleListingsCubit>().getSaleListings();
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
      ),
    );
  }
}
