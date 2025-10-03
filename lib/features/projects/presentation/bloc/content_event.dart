part of 'content_bloc.dart';

@freezed
class ContentEvent with _$ContentEvent {
  const factory ContentEvent.getUserContents() = _GetUserContents;

  const factory ContentEvent.getFullContentById(String contentId) = _GetFullContentById;
}
