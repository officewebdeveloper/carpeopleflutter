part of 'faqs_list_bloc.dart';

abstract class FaqsListState extends Equatable {
  const FaqsListState();

  @override
  List<Object> get props => [];
}

class FaqsListInitial extends FaqsListState {}

class FaqsListLoading extends FaqsListState {}

class FaqsNextListLoading extends FaqsListState {}

class FaqsListLoaded extends FaqsListState {
  final List<Faq> faqsList;

  const FaqsListLoaded({required this.faqsList});

  @override
  List<Object> get props => [faqsList];
}

class FaqsListError extends FaqsListState {
  final Failure failure;

  const FaqsListError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
