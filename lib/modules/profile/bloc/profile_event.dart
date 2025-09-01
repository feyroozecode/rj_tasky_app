import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadProfileList extends ProfileEvent {}

class RefreshProfileList extends ProfileEvent {}

class SelectProfileItem extends ProfileEvent {
  final String id;
  
  const SelectProfileItem(this.id);
  
  @override
  List<Object?> get props => [id];
}

class CreateProfileEvent extends ProfileEvent {
  final Map<String, dynamic> data;
  
  const CreateProfileEvent(this.data);
  
  @override
  List<Object?> get props => [data];
}

class UpdateProfileEvent extends ProfileEvent {
  final String id;
  final Map<String, dynamic> data;
  
  const UpdateProfileEvent(this.id, this.data);
  
  @override
  List<Object?> get props => [id, data];
}

class DeleteProfileEvent extends ProfileEvent {
  final String id;
  
  const DeleteProfileEvent(this.id);
  
  @override
  List<Object?> get props => [id];
}
