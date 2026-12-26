import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:home_space/shared/models/listing_card_model.dart';

@immutable
sealed class FavouritesDetailsState extends Equatable {
  const FavouritesDetailsState();

  @override
  List<Object?> get props => [];
}

final class FavouritesDetailsInitial extends FavouritesDetailsState {
  const FavouritesDetailsInitial();
}

final class FavouritesDetailsListingsUpdated extends FavouritesDetailsState {
  const FavouritesDetailsListingsUpdated({required this.listings});

  final List<ListingCardModel> listings;

  @override
  List<Object?> get props => [listings];
}
