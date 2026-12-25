import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../../core/utils/assets.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';
import '../../../../../shared/widgets/custom_oval_container.dart';

class ListingCardDetailsPersonalListTile extends StatelessWidget {
  const ListingCardDetailsPersonalListTile({
    super.key,
    this.saleListingsEntity,
  });

  final SaleListingsEntity? saleListingsEntity;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.all(12.r),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.kBorderColor, width: 1.w),
        borderRadius: BorderRadius.circular(12.r),
      ),
      leading: const CircleAvatar(
        backgroundImage: AssetImage(Assets.assetsImagesPersonalImage2),
      ),
      title: Text(
        saleListingsEntity?.agentName ?? "Robert daniel",
        style: AppTextStyles.regular16,
      ),
      trailing: CustomOvalContainer(
        borderColor: AppColors.kTransparentColor,
        backgroundColor: AppColors.kMediumPrimaryColor,
        width: 40,
        height: 40,
        widget: Icon(
          Iconsax.call_copy,
          color: AppColors.kWhiteColor,
          size: 20.r,
        ),
      ),
    );
  }
}
