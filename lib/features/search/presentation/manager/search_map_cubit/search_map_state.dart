import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
sealed class SearchMapState extends Equatable {
  const SearchMapState();

  @override
  List<Object?> get props => [];
}

final class SearchMapListMode extends SearchMapState {
  const SearchMapListMode();
}

final class SearchMapViewActive extends SearchMapState {
  const SearchMapViewActive({this.selectedIndex = 0});

  final int selectedIndex;

  @override
  List<Object?> get props => [selectedIndex];
}
