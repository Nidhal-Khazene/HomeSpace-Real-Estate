import 'package:flutter/material.dart';
import 'package:home_space/features/auth/presentation/views/finish_sign_up_view.dart';
import 'package:home_space/features/auth/presentation/views/login_or_sign_up_password_view.dart';
import 'package:home_space/features/auth/presentation/views/login_view.dart';
import 'package:home_space/features/auth/presentation/views/password_reset_link_view.dart';
import 'package:home_space/features/auth/presentation/views/reset_password_view.dart';
import 'package:home_space/features/auth/presentation/views/turn_on_notification_view.dart';
import 'package:home_space/features/chats/presentation/views/chat_room_view.dart';
import 'package:home_space/features/chats/presentation/views/chats_view.dart';
import 'package:home_space/features/chats/presentation/views/no_message_yet_in_your_inbox_view.dart';
import 'package:home_space/features/favourites/presentation/views/favourites_list_tile_item_details_view.dart';
import 'package:home_space/features/favourites/presentation/views/favourites_view.dart';
import 'package:home_space/features/favourites/presentation/views/no_listing_on_your_wishlist_yet_view.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/home/presentation/views/home_notification_view.dart';
import 'package:home_space/features/home/presentation/views/home_view.dart';
import 'package:home_space/features/home/presentation/views/listing_card_details_image_view.dart';
import 'package:home_space/features/home/presentation/views/listing_card_details_view.dart';
import 'package:home_space/features/home/presentation/views/schedule_tour_view.dart';
import 'package:home_space/features/home/presentation/views/send_enquiry_success_view.dart';
import 'package:home_space/features/home/presentation/views/send_enquiry_view.dart';
import 'package:home_space/features/home/presentation/views/share_listing_view.dart';
import 'package:home_space/features/on_boarding/presentation/views/on_boarding_page_view.dart';
import 'package:home_space/features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';
import 'package:home_space/features/search/presentation/views/search_filters_view.dart';
import 'package:home_space/features/search/presentation/views/search_view.dart';
import 'package:home_space/features/settings/presentation/views/contact_support_view.dart';
import 'package:home_space/features/settings/presentation/views/edit_profile_view.dart';
import 'package:home_space/features/settings/presentation/views/help_center_view.dart';
import 'package:home_space/features/settings/presentation/views/monthly_payment_breakdown_view.dart';
import 'package:home_space/features/settings/presentation/views/mortgage_calculator_form_view.dart';
import 'package:home_space/features/settings/presentation/views/settings_notifications_view.dart';
import 'package:home_space/features/settings/presentation/views/settings_view.dart';
import 'package:home_space/features/splash/presentation/views/splash_view.dart';
import 'package:home_space/shared/widgets/custom_bottom_navigation_bar.dart';

Route<dynamic>? onGenerateRoutes(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(builder: (context) => const SplashView());
    case OnBoardingView.routeName:
      return MaterialPageRoute(builder: (context) => const OnBoardingView());
    case LoginView.routeName:
      return MaterialPageRoute(builder: (context) => const LoginView());
    case LoginOrSignUpPassword.routeName:
      return MaterialPageRoute(
        builder: (context) => const LoginOrSignUpPassword(),
      );
    case FinishSignUpView.routeName:
      return MaterialPageRoute(builder: (context) => const FinishSignUpView());
    case TurnOnNotification.routeName:
      return MaterialPageRoute(
        builder: (context) => const TurnOnNotification(),
      );
    case ResetPasswordView.routeName:
      return MaterialPageRoute(builder: (context) => const ResetPasswordView());
    case PasswordResetLinkView.routeName:
      return MaterialPageRoute(
        builder: (context) => const PasswordResetLinkView(),
      );
    case OnBoardingPageView.routeName:
      return MaterialPageRoute(
        builder: (context) => const OnBoardingPageView(),
      );
    case HomeView.routeName:
      return MaterialPageRoute(builder: (context) => const HomeView());
    case SearchView.routeName:
      return MaterialPageRoute(builder: (context) => const SearchView());
    case SearchFiltersView.routeName:
      final initialFilters = settings.arguments is SearchFiltersEntity
          ? settings.arguments! as SearchFiltersEntity
          : SearchFiltersEntity.empty;
      return MaterialPageRoute(
        builder: (context) =>
            SearchFiltersView(initialFilters: initialFilters),
      );
    case CustomBottomNavigationBar.routeName:
      return MaterialPageRoute(
        builder: (context) => const CustomBottomNavigationBar(),
      );
    case ListingCardDetailsView.routeName:
      final SaleListingsEntity saleListingsEntity =
          settings.arguments as SaleListingsEntity;
      return MaterialPageRoute(
        builder: (context) =>
            ListingCardDetailsView(saleListingsEntity: saleListingsEntity),
      );
    case ListingCardDetailsImageView.routeName:
      final List<String> images = settings.arguments as List<String>;
      return MaterialPageRoute(
        builder: (context) => ListingCardDetailsImageView(images: images),
      );
    case SendEnquiryView.routeName:
      return MaterialPageRoute(builder: (context) => const SendEnquiryView());
    case SendEnquirySuccessView.routeName:
      return MaterialPageRoute(
        builder: (context) => const SendEnquirySuccessView(),
      );
    case HomeNotificationView.routeName:
      return MaterialPageRoute(
        builder: (context) => const HomeNotificationView(),
      );
    case ScheduleTourView.routeName:
      return MaterialPageRoute(builder: (context) => const ScheduleTourView());
    case ShareListingView.routeName:
      return MaterialPageRoute(builder: (context) => const ShareListingView());
    case FavouritesView.routeName:
      return MaterialPageRoute(builder: (context) => const FavouritesView());
    case FavouritesListTileItemDetails.routeName:
      return MaterialPageRoute(
        builder: (context) => const FavouritesListTileItemDetails(),
      );
    case NoListingOnYourWishlistYet.routeName:
      return MaterialPageRoute(
        builder: (context) => const NoListingOnYourWishlistYet(),
      );
    case SettingsView.routeName:
      return MaterialPageRoute(builder: (context) => const SettingsView());
    case HelpCenter.routeName:
      return MaterialPageRoute(builder: (context) => const HelpCenter());
    case EditProfile.routeName:
      return MaterialPageRoute(builder: (context) => const EditProfile());
    case MortgageCalculatorForm.routeName:
      return MaterialPageRoute(
        builder: (context) => const MortgageCalculatorForm(),
      );
    case MonthlyPaymentBreakdownView.routeName:
      return MaterialPageRoute(
        builder: (context) => const MonthlyPaymentBreakdownView(),
      );
    case ContactSupportView.routeName:
      return MaterialPageRoute(
        builder: (context) => const ContactSupportView(),
      );
    case SettingsNotificationsView.routeName:
      return MaterialPageRoute(
        builder: (context) => const SettingsNotificationsView(),
      );
    // Chats
    case ChatsView.routeName:
      return MaterialPageRoute(builder: (context) => const ChatsView());
    case ChatRoomView.routeName:
      return MaterialPageRoute(
        builder: (context) => const ChatRoomView(),
        settings: settings,
      );
    case NoMessageYetInYourInboxView.routeName:
      return MaterialPageRoute(
        builder: (context) => const NoMessageYetInYourInboxView(),
      );
    default:
      return null;
  }
}
