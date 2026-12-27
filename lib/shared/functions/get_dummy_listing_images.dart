import 'dart:math';

import 'package:home_space/core/utils/assets.dart';

List<String> getDummyListingImages({Random? random}) {
  final images = [
    Assets.assetsImagesListingBackgroundImage1,
    Assets.assetsImagesListingBackgroundImage2,
    Assets.assetsImagesListingBackgroundImage3,
    Assets.assetsImagesListingBackgroundImage4,
    Assets.assetsImagesListingBackgroundImage5,
    Assets.assetsImagesListingBackgroundImage6,
    Assets.assetsImagesListingBackgroundImage7,
    Assets.assetsImagesListingBackgroundImage8,
    Assets.assetsImagesListingBackgroundImage9,
    Assets.assetsImagesListingBackgroundImage10,
    Assets.assetsImagesListingBackgroundImage11,
    Assets.assetsImagesListingBackgroundImage12,
    Assets.assetsImagesListingBackgroundImage13,
    Assets.assetsImagesListingBackgroundImage14,
  ];
  images.shuffle(random);
  return images;
}
