import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/features/favourites/presentation/manager/favourites_details_cubit/favourites_details_cubit.dart';
import 'package:home_space/features/favourites/presentation/views/widgets/favourites_list_tile_item_details_view_body.dart';

class FavouritesListTileItemDetails extends StatelessWidget {
  const FavouritesListTileItemDetails({super.key});

  static const String routeName = "FavouritesListTileItemDetails";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (_) => FavouritesDetailsCubit(),
          child: const FavouritesListTileItemDetailsViewBody(),
        ),
      ),
    );
  }
}
