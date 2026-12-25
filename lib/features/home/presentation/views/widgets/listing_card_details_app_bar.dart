import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:home_space/shared/functions/show_failure_snack_bar.dart';
import 'package:home_space/shared/functions/show_success_snack_bar.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../../core/utils/assets.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../shared/widgets/custom_go_back_button.dart';
import '../../../../../shared/widgets/custom_oval_container.dart';

class ListingCardDetailsAppBar extends StatefulWidget {
  const ListingCardDetailsAppBar({super.key});

  @override
  State<ListingCardDetailsAppBar> createState() =>
      _ListingCardDetailsAppBarState();
}

class _ListingCardDetailsAppBarState extends State<ListingCardDetailsAppBar> {
  bool isLoved = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomGoBackButton(
          onTap: () {
            Navigator.pop(context);
          },
        ),
        CustomOvalContainer(
          onTap: () {
            setState(() {
              isLoved = !isLoved;
            });
            if (isLoved) {
              showSuccessSnackBar(context, message: "Saved to Favourites");
            } else {
              showFailureSnackBar(context, message: "Removed from Favourites");
            }
          },
          height: 40,
          width: 40,
          backgroundColor: AppColors.kTransparentColor,
          borderColor: AppColors.kBorderColor,
          widget: isLoved
              ? Icon(Iconsax.heart, color: AppColors.kRedColor, size: 20.r)
              : SvgPicture.asset(
                  Assets.assetsImagesIconsHeartBlackOutlinedIcon,
                  width: 20.r,
                  height: 20.r,
                ),
        ),
      ],
    );
  }
}
