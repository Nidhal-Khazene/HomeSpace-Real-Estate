import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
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
            current is GetSaleListingsPaginationLoading ||
            current is GetSaleListingsPaginationFailure ||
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
            key: ValueKey(_switcherKey(state)),
            child: _buildContent(state),
          ),
        );
      },
    );
  }

  Object _switcherKey(GetSaleListingsState state) {
    if (state is GetSaleListingsSuccess ||
        state is GetSaleListingsPaginationLoading ||
        state is GetSaleListingsPaginationFailure) {
      return GetSaleListingsSuccess;
    }
    return state.runtimeType;
  }

  Widget _buildContent(GetSaleListingsState state) {
    return switch (state) {
      GetSaleListingsInitial() => const SizedBox.shrink(),
      GetSaleListingsLoading() => Skeletonizer(
        child: SaleListingsListView(saleListings: getDummySaleListings()),
      ),
      GetSaleListingsFailure(:final errMessage) => SaleListingsErrorView(
        errMessage: errMessage,
      ),
      GetSaleListingsSuccess(:final listings) => _buildListingsContent(listings),
      GetSaleListingsPaginationLoading(:final listings) =>
        _buildListingsContent(listings, isPaginationLoading: true),
      GetSaleListingsPaginationFailure(:final listings) =>
        _buildListingsContent(listings),
    };
  }

  Widget _buildListingsContent(
    List<SaleListingsEntity> listings, {
    bool isPaginationLoading = false,
  }) {
    if (listings.isEmpty) {
      return const CustomNoDataView();
    }
    return Column(
      children: [
        SaleListingsListView(saleListings: listings),
        if (isPaginationLoading) const SaleListingsPaginationLoader(),
      ],
    );
  }
}
