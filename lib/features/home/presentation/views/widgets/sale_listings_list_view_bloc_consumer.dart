import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/features/home/presentation/manager/get_sale_listings_cubit/get_sale_listings_cubit.dart';
import 'package:home_space/features/home/presentation/views/widgets/sale_listings_error_view.dart';
import 'package:home_space/features/home/presentation/views/widgets/sale_listings_list_view.dart';
import 'package:home_space/features/home/presentation/views/widgets/sale_listings_pagination_loader.dart';
import 'package:home_space/shared/functions/get_dummy_sale_listings.dart';
import 'package:home_space/shared/functions/show_failure_snack_bar.dart';
import 'package:home_space/shared/widgets/custom_no_data_view.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SaleListingsListViewBlocConsumer extends StatelessWidget {
  const SaleListingsListViewBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetSaleListingsCubit, GetSaleListingsState>(
      listenWhen: (previous, current) =>
          current is GetSaleListingsPaginationFailure,
      listener: (context, state) {
        if (state is GetSaleListingsPaginationFailure) {
          showFailureSnackBar(
            context,
            message: state.errMessage,
            duration: const Duration(seconds: 2),
          );
        }
      },
      buildWhen: (previous, current) {
        return current is GetSaleListingsLoading ||
            current is GetSaleListingsSuccess ||
            current is GetSaleListingsFailure;
      },
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: KeyedSubtree(
            key: ValueKey(state.runtimeType),
            child: _buildContent(state),
          ),
        );
      },
    );
  }

  Widget _buildContent(GetSaleListingsState state) {
    if (state is GetSaleListingsLoading) {
      return Skeletonizer(
        child: SaleListingsListView(saleListings: getDummySaleListings()),
      );
    } else if (state is GetSaleListingsFailure) {
      return SaleListingsErrorView(errMessage: state.errMessage);
    } else if (state is GetSaleListingsSuccess) {
      if (state.listings.isEmpty) {
        return const CustomNoDataView();
      }
      return Column(
        children: [
          SaleListingsListView(saleListings: state.listings),
          if (state.isPaginationLoading) const SaleListingsPaginationLoader(),
        ],
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}
