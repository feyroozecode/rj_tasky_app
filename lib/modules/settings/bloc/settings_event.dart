import 'package:equatable/equatable.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadSettingsList extends SettingsEvent {}

class RefreshSettingsList extends SettingsEvent {}

class SelectSettingsItem extends SettingsEvent {
  final String id;
  
  const SelectSettingsItem(this.id);
  
  @override
  List<Object?> get props => [id];
}

class CreateSettingsEvent extends SettingsEvent {
  final Map<String, dynamic> data;
  
  const CreateSettingsEvent(this.data);
  
  @override
  List<Object?> get props => [data];
}

class UpdateSettingsEvent extends SettingsEvent {
  final String id;
  final Map<String, dynamic> data;
  
  const UpdateSettingsEvent(this.id, this.data);
  
  @override
  List<Object?> get props => [id, data];
}

class DeleteSettingsEvent extends SettingsEvent {
  final String id;
  
  const DeleteSettingsEvent(this.id);
  
  @override
  List<Object?> get props => [id];
}
