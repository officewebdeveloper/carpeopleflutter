part of 'select_car_brand_bloc.dart';

abstract class SelectCarBrandEvent extends Equatable {
  const SelectCarBrandEvent();

  @override
  List<Object> get props => [];
}

class SearchCarBrandEvent extends SelectCarBrandEvent {
  final List<String?> brandsList;
  final String query;

  const SearchCarBrandEvent(this.query, this.brandsList);

  @override
  List<Object> get props => [query, brandsList];
}

class SearchCarModelEvent extends SelectCarBrandEvent {
  final List<String?> modelsList;
  final String query;

  const SearchCarModelEvent(this.query, this.modelsList);

  @override
  List<Object> get props => [query, modelsList];
}
