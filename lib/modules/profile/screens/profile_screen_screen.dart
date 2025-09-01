import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rj_tasky_app/modules/profile/repository/profile_repository.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';

class ProfileScreenScreen extends StatelessWidget {
  const ProfileScreenScreen({super.key, required this.profileRepository});
  final ProfileRepository profileRepository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProfileBloc(profileRepository)..add(LoadProfileList()),
      child: Scaffold(
        appBar: AppBar(title: Text('Profile Screen')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.dashboard, size: 64),
              SizedBox(height: 16),
              Text(
                'Profile Screen',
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
