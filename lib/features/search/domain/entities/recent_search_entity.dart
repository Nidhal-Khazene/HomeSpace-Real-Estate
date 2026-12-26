import 'package:equatable/equatable.dart';

class RecentSearchEntity extends Equatable {
  const RecentSearchEntity({required this.query});

  final String query;

  @override
  List<Object?> get props => [query];
}
