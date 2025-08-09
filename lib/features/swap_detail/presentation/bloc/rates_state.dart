part of 'rates_bloc.dart';

@freezed
class RatesState with _$RatesState {
  const factory RatesState.initial() = _Initial;
  const factory RatesState.loading() = _Loading;
  const factory RatesState.loaded(List<Comment> rates) = _Loaded;
  const factory RatesState.error(Failure failure) = _Error;
}
