import 'package:equatable/equatable.dart';
import '../models/profile_model.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();
  
  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final List<ProfileModel> items;
  
  const ProfileLoaded(this.items);
  
  @override
  List<Object?> get props => [items];
}

class ProfileError extends ProfileState {
  final String message;
  
  const ProfileError(this.message);
  
  @override
  List<Object?> get props => [message];
}

class ProfileItemSelected extends ProfileState {
  final ProfileModel item;
  
  const ProfileItemSelected(this.item);
  
  @override
  List<Object?> get props => [item];
}
