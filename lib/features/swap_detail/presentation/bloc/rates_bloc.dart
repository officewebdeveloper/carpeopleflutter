import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums/comment_type.dart';
import '../../../../core/error/failures.dart';
import '../../../../injectable.dart';
import '../../../profile/domain/entities/comment.dart';
import '../../../profile/domain/usescases/get_comments_by_id.dart';

part 'rates_bloc.freezed.dart';
part 'rates_event.dart';
part 'rates_state.dart';

class RatesBloc extends Bloc<RatesEvent, RatesState> {
  final GetCommentsById getCommentsById = getIt.get<GetCommentsById>();
  RatesBloc() : super(const _Initial()) {
    on<RatesEvent>((event, emit) async {
      emit(const _Loading());
      final failureOrResult = await getCommentsById.getComments(
        event.userId,
        CommentType.sent,
      );

      emit(
        failureOrResult.fold(
          (failure) => _Error(failure),
          (result) => _Loaded(result),
        ),
      );
    });
  }
}
