import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/core/routing/on_generate_route.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/features/favourites/presentation/views/widgets/favourites_listing_card.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card.dart';
import 'package:home_space/features/settings/presentation/views/mortgage_calculator_form_view.dart';
import 'package:home_space/shared/widgets/toggle_container_switch.dart';

void main() {
  testWidgets('AppTextStyles scales fontSize with ScreenUtilPlusInit', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(896, 1994);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    double? renderedFontSize;

    await tester.pumpWidget(
      ScreenUtilPlusInit(
        designSize: const Size(448, 997),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            home: Builder(
              builder: (context) {
                renderedFontSize = AppTextStyles.medium16.fontSize;
                return Text('Scaled', style: AppTextStyles.medium16);
              },
            ),
          );
        },
      ),
    );
    await tester.pump();

    expect(renderedFontSize, equals(32.0));
  });

  testWidgets(
    'MortgageCalculatorForm enables Continue button when all fields filled',
    (tester) async {
      tester.view.physicalSize = const Size(448, 997);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ScreenUtilPlusInit(
          designSize: const Size(448, 997),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return const MaterialApp(
              onGenerateRoute: onGenerateRoutes,
              home: MortgageCalculatorForm(),
            );
          },
        ),
      );
      await tester.pump();

      final fields = find.byType(TextField);
      expect(fields, findsNWidgets(5));

      await tester.enterText(fields.at(0), '400000');
      await tester.enterText(fields.at(1), '80000');
      await tester.enterText(fields.at(2), '30');
      await tester.enterText(fields.at(3), '5.5');
      await tester.enterText(fields.at(4), '10001');
      await tester.pump();

      final continueButton = tester.widget<Container>(
        find
            .ancestor(
              of: find.text('Continue'),
              matching: find.byType(Container),
            )
            .first,
      );
      final decoration = continueButton.decoration as BoxDecoration;
      expect(decoration.color, equals(AppColors.kPrimaryColor));
    },
  );

  for (final screenSize in [const Size(448, 997), const Size(375, 812)]) {
    testWidgets(
      'ListingCard, FavouritesListingCard, and ToggleContainerSwitch render without overflow at $screenSize',
      (tester) async {
        tester.view.physicalSize = screenSize;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final sampleListing = SaleListingsEntity(
          price: 450000,
          formattedAddress: '4517 Washington Ave. Manchester, Kentucky 39495',
          agentName: 'Agent',
          propertyType: 'House',
          bedrooms: 3,
          bathrooms: 2,
          squareFootage: 1200,
          lotSize: 0,
          city: 'Manchester',
        );

        await tester.pumpWidget(
          ScreenUtilPlusInit(
            designSize: const Size(448, 997),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return MaterialApp(
                home: Scaffold(
                  body: SingleChildScrollView(
                    child: Column(
                      children: [
                        ListingCard(
                          image: Assets.assetsImagesListingBackgroundImage1,
                          saleListingsEntity: sampleListing,
                        ),
                        const FavouritesListingCard(
                          title: '2715 Ash Dr. San Jose, South Dakota 83475',
                          image: Assets.assetsImagesListTileImagesImage1,
                          price: 650,
                        ),
                        const ToggleContainerSwitch(),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byType(ToggleContainerSwitch));
        await tester.pumpAndSettle();

        expect(find.byType(ListingCard), findsOneWidget);
        expect(find.byType(FavouritesListingCard), findsOneWidget);
        expect(find.byType(ToggleContainerSwitch), findsOneWidget);
      },
    );
  }
}
