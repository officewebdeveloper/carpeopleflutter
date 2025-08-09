part of 'delete_ad_bloc.dart';

abstract class DeleteAdEvent extends Equatable {
  const DeleteAdEvent();

  @override
  List<Object?> get props => [];
}

class PostDeleteAdEvent extends DeleteAdEvent {
  final AppLocalizations? locale;
  final String? adId;
  final DeleteSource source;

  const PostDeleteAdEvent(this.locale, this.adId, this.source);

  @override
  List<Object?> get props => [locale, adId, source];
}

class PutHibernateAdEvent extends DeleteAdEvent {
  final AppLocalizations? locale;
  final String? adId;
  final bool type;

  const PutHibernateAdEvent(
    this.locale,
    this.adId,
    this.type,
  );

  @override
  List<Object?> get props => [
        locale,
        adId,
        type,
      ];
}
