import '../../../core/network/api_service.dart';
import '../models/profile_model.dart';

class ProfileRepository {
  final ApiService _apiService;

  ProfileRepository(this._apiService);

  Future<List<ProfileModel>> getProfileList() async {
    try {
      final response = await _apiService.get('/api/profile/list');
      if (response.data is List) {
        return (response.data as List)
            .map((item) => ProfileModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      throw Exception('Failed to fetch profile list: $e');
    }
  }

  Future<ProfileModel> getProfileById(String id) async {
    try {
      final response = await _apiService.get('/api/profile/$id');
      return ProfileModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to fetch profile: $e');
    }
  }

  Future<ProfileModel> createProfile(ProfileModel profile) async {
    try {
      final response = await _apiService.post(
        '/api/profile',
        data: profile.toJson(),
      );
      return ProfileModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to create profile: $e');
    }
  }

  Future<ProfileModel> updateProfile(String id, ProfileModel profile) async {
    try {
      final response = await _apiService.put(
        '/api/profile/$id',
        data: profile.toJson(),
      );
      return ProfileModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  Future<bool> deleteProfile(String id) async {
    try {
      await _apiService.delete('/api/profile/$id');
      return true;
    } catch (e) {
      throw Exception('Failed to delete profile: $e');
    }
  }
}
