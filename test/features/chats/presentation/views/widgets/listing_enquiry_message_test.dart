import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_space/features/chats/presentation/views/chat_room_view.dart';
import 'package:home_space/features/chats/presentation/views/widgets/listing_enquiry_message.dart';

void main() {
  for (final screenSize in [
    const Size(448, 997),
    const Size(440, 956),
    const Size(375, 812),
    const Size(360, 890),
  ]) {
    testWidgets(
      'ListingEnquiryMessage and ChatRoomView render without overflow at $screenSize',
      (tester) async {
        tester.view.physicalSize = screenSize;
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
              return const MaterialApp(home: ChatRoomView());
            },
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(ListingEnquiryMessage), findsOneWidget);
      },
    );
  }
}
