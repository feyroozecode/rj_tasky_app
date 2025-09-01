import 'package:equatable/equatable.dart';
import '../models/settings_model.dart';

abstract class SettingsState extends Equatable {
  const SettingsState();
  
  @override
  List<Object?> get props => [];
}

class SettingsInitial extends SettingsState {}

class SettingsLoading extends SettingsState {}

class SettingsLoaded extends SettingsState {
  final List<SettingsModel> items;
  
  const SettingsLoaded(this.items);
  
  @override
  List<Object?> get props => [items];
}

class SettingsError extends SettingsState {
  final String message;
  
  const SettingsError(this.message);
  
  @override
  List<Object?> get props => [message];
}

class SettingsItemSelected extends SettingsState {
  final SettingsModel item;
  
  const SettingsItemSelected(this.item);
  
  @override
  List<Object?> get props => [item];
}
