import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../domain/entities/faq.dart';
import '../../domain/usescases/get_faqs_list.dart';

part 'faqs_list_event.dart';
part 'faqs_list_state.dart';

@injectable
class FaqsListBloc extends Bloc<FaqsListEvent, FaqsListState> {
  final GetFaqsList? getFaqsList;

  final List<Faq> _faqs = [];
  int get _lastArrangeId =>
      _faqs.isNotEmpty ? _faqs.last.arrange?.toInt() ?? -1 : -1;
  int _lastPageLength = 0;

  List<Faq> get faqs => _faqs;
  bool get hasMore => _lastPageLength >= AppConsts.smallItemsPaginationSize;
  FaqsListBloc(
    this.getFaqsList,
  ) : super(FaqsListInitial()) {
    on<GetFaqsListEvent>(
      (event, emit) => _getFaqs(event, emit),
    );

    on<GetNextFaqsListEvent>(
      (event, emit) => _getNextFaqs(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  _getFaqs(GetFaqsListEvent event, Emitter<FaqsListState> emit) async {
    emit(FaqsListLoading());
    final failureOrList = await getFaqsList!.getData(
      -1,
      AppConsts.smallItemsPaginationSize,
    );
    _faqs.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => FaqsListError(failure: failure),
        (faqsList) {
          _lastPageLength = faqsList.length;
          _faqs.addAll(faqsList);
          return FaqsListLoaded(faqsList: faqsList);
        },
      ),
    );
  }

  _getNextFaqs(GetNextFaqsListEvent event, Emitter<FaqsListState> emit) async {
    emit(FaqsNextListLoading());
    final failureOrList = await getFaqsList!.getData(
      _lastArrangeId,
      AppConsts.smallItemsPaginationSize,
    );
    emit(
      failureOrList.fold(
        (failure) => FaqsListError(failure: failure),
        (faqsList) {
          _lastPageLength = faqsList.length;
          _faqs.addAll(faqsList);
          return FaqsListLoaded(faqsList: faqsList);
        },
      ),
    );
  }
}
