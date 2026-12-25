import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/chats/presentation/views/chat_room_view.dart';
import 'package:home_space/shared/functions/build_list_tile_border.dart';
import 'package:home_space/shared/widgets/custom_circle_container.dart';

class ChatsViewBody extends StatelessWidget {
  const ChatsViewBody({super.key});

  static final List<Image> imagesList = [
    Image.asset(Assets.assetsImagesPersonalAccount),
    Image.asset(Assets.assetsImagesPersonalImage2),
    Image.asset(Assets.assetsImagesPersonalImage3),
    Image.asset(Assets.assetsImagesPersonalImage4),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          Text("Chats", style: AppTextStyles.bold16),
          SizedBox(height: 16.h),
          Column(
            spacing: 12.h,
            children: List.generate(
              imagesList.length,
              (index) => GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    ChatRoomView.routeName,
                    arguments: imagesList[index].image,
                  );
                },
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 16.h,
                  ),
                  minTileHeight: 32.h,
                  isThreeLine: true,
                  shape: buildListTileRoundedRectangleBorder(),
                  leading: CustomCircleContainer(
                    backgroundColor: AppColors.kTransparentColor,
                    borderColor: AppColors.kTransparentColor,
                    widget: imagesList[index],
                  ),
                  title: Text("Robert daniel", style: AppTextStyles.regular12),
                  subtitle: Text(
                    'I will send you more listings for you to check out..how about that ?',
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.kFontSecondaryColor,
                    ),
                  ),
                  trailing: Text(
                    "10:24AM",
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.kMediumPrimaryColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
