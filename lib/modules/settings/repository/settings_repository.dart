import '../../../core/network/api_service.dart';
import '../models/settings_model.dart';

class SettingsRepository {
  final ApiService _apiService;

  SettingsRepository(this._apiService);

  Future<List<SettingsModel>> getSettingsList() async {
    try {
      final response = await _apiService.get('/api/settings/list');
      if (response.data is List) {
        return (response.data as List)
            .map((item) => SettingsModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      throw Exception('Failed to fetch settings list: $e');
    }
  }

  Future<SettingsModel> getSettingsById(String id) async {
    try {
      final response = await _apiService.get('/api/settings/$id');
      return SettingsModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to fetch settings: $e');
    }
  }

  Future<SettingsModel> createSettings(SettingsModel settings) async {
    try {
      final response = await _apiService.post(
        '/api/settings',
        data: settings.toJson(),
      );
      return SettingsModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to create settings: $e');
    }
  }

  Future<SettingsModel> updateSettings(
    String id,
    SettingsModel settings,
  ) async {
    try {
      final response = await _apiService.put(
        '/api/settings/$id',
        data: settings.toJson(),
      );
      return SettingsModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to update settings: $e');
    }
  }

  Future<bool> deleteSettings(String id) async {
    try {
      await _apiService.delete('/api/settings/$id');
      return true;
    } catch (e) {
      throw Exception('Failed to delete settings: $e');
    }
  }
}
