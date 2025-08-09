import 'package:equatable/equatable.dart';

class Faq extends Equatable {
  const Faq({
    required this.id,
    required this.created,
    required this.updated,
    required this.question,
    required this.answer,
    required this.arrange,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final String? question;
  final String? answer;
  final num? arrange;

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        question,
        answer,
        arrange,
      ];
}
