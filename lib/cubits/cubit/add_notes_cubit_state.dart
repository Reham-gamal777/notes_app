part of 'add_notes_cubit_cubit.dart';

sealed class AddNotesCubitState extends Equatable {
  const AddNotesCubitState();

  @override
  List<Object> get props => [];
}

final class AddNotesCubitInitial extends AddNotesCubitState {}
class AddNotesCubitLoading extends AddNotesCubitState {}
final class AddNotesCubitSuccess extends AddNotesCubitState {}
final class AddNotesCubitFailure extends AddNotesCubitState {
  final String errorMessage;

  const AddNotesCubitFailure(this.errorMessage);

}
