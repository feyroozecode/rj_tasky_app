import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/settings_bloc.dart';
import '../bloc/settings_event.dart';
import '../bloc/settings_state.dart';
import '../models/settings_model.dart';
import '../../../app/service_locator.dart';

class SettingsScreenScreen extends StatelessWidget {
  const SettingsScreenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SettingsBloc>()..add(LoadSettingsList()),
      child: Scaffold(
        appBar: AppBar(title: Text('Settings Screen')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.dashboard, size: 64),
              SizedBox(height: 16),
              Text(
                'Settings Screen',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('Welcome to your new screen!'),
            ],
          ),
        ),
      ),
    );
  }
}
