import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../constants/app_constants.dart';

class SecureStorageHelper {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.unlocked,
    ),
  );
  
  // Generic methods
  static Future<void> setString(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e) {
      print('Error writing to secure storage: $e');
    }
  }
  
  static Future<String?> getString(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      print('Error reading from secure storage: $e');
      return null;
    }
  }
  
  static Future<void> setBool(String key, bool value) async {
    await setString(key, value.toString());
  }
  
  static Future<bool> getBool(String key) async {
    final value = await getString(key);
    return value?.toLowerCase() == 'true';
  }
  
  static Future<void> remove(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      print('Error removing from secure storage: $e');
    }
  }
  
  static Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
    } catch (e) {
      print('Error clearing secure storage: $e');
    }
  }
  
  // Auth specific helpers
  static Future<void> saveAuthToken(String token) async {
    await setString(AppConstants.keyAccessToken, token);
  }
  
  static Future<String?> getAuthToken() async {
    return await getString(AppConstants.keyAccessToken);
  }
  
  static Future<void> saveRefreshToken(String token) async {
    await setString(AppConstants.keyRefreshToken, token);
  }
  
  static Future<String?> getRefreshToken() async {
    return await getString(AppConstants.keyRefreshToken);
  }
  
  static Future<void> saveUserId(String userId) async {
    await setString(AppConstants.keyUserId, userId);
  }
  
  static Future<String?> getUserId() async {
    return await getString(AppConstants.keyUserId);
  }
  
  static Future<void> setLoggedIn(bool isLoggedIn) async {
    await setBool(AppConstants.keyIsLoggedIn, isLoggedIn);
  }
  
  static Future<bool> isLoggedIn() async {
    return await getBool(AppConstants.keyIsLoggedIn);
  }
  
  static Future<void> saveUserData(String userData) async {
    await setString(AppConstants.keyUserData, userData);
  }
  
  static Future<String?> getUserData() async {
    return await getString(AppConstants.keyUserData);
  }
  
  // Theme and settings
  static Future<void> saveThemeMode(String themeMode) async {
    await setString(AppConstants.keyThemeMode, themeMode);
  }
  
  static Future<String?> getThemeMode() async {
    return await getString(AppConstants.keyThemeMode);
  }
  
  static Future<void> saveLanguage(String language) async {
    await setString(AppConstants.keyLanguage, language);
  }
  
  static Future<String?> getLanguage() async {
    return await getString(AppConstants.keyLanguage);
  }
  
  // Complete logout - clears all auth data
  static Future<void> logout() async {
    await remove(AppConstants.keyAccessToken);
    await remove(AppConstants.keyRefreshToken);
    await remove(AppConstants.keyUserId);
    await remove(AppConstants.keyUserData);
    await setBool(AppConstants.keyIsLoggedIn, false);
  }
  
  // Check if user has valid session
  static Future<bool> hasValidSession() async {
    final isLoggedIn = await getBool(AppConstants.keyIsLoggedIn);
    final token = await getAuthToken();
    return isLoggedIn && token != null && token.isNotEmpty;
  }
  
  // Save complete user session
  static Future<void> saveUserSession({
    required String accessToken,
    required String userId,
    required String userData,
    String? refreshToken,
  }) async {
    await saveAuthToken(accessToken);
    await saveUserId(userId);
    await saveUserData(userData);
    if (refreshToken != null) {
      await saveRefreshToken(refreshToken);
    }
    await setLoggedIn(true);
  }
}

class AppHelpers {
  static void showSnackBar(BuildContext context, String message, {bool isError = false}) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: isError ? Colors.red : Colors.green,
      duration: const Duration(seconds: 3),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
  
  static void showErrorDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
  
  static void showConfirmDialog(
    BuildContext context,
    String title,
    String message,
    VoidCallback onConfirm, {
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }
  
  static void showLoadingDialog(BuildContext context, {String message = 'Loading...'}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 16),
            Text(message),
          ],
        ),
      ),
    );
  }
  
  static void hideLoadingDialog(BuildContext context) {
    Navigator.pop(context);
  }
  
  static String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
  
  static String formatDateTime(DateTime dateTime) {
    return '${formatDate(dateTime)} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
  
  static String formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
  
  static String formatCurrency(double amount, {String symbol = '\$'}) {
    return '$symbol${amount.toStringAsFixed(2)}';
  }
  
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
  
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
  
  static String capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }
  
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
  
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
      case 'success':
      case 'completed':
        return Colors.green;
      case 'pending':
      case 'warning':
        return Colors.orange;
      case 'error':
      case 'failed':
      case 'cancelled':
        return Colors.red;
      case 'inactive':
      case 'disabled':
        return Colors.grey;
      default:
        return Colors.blue;
    }
  }
  
  static void copyToClipboard(BuildContext context, String text) {
    // Note: You'll need to add clipboard package
    // Clipboard.setData(ClipboardData(text: text));
    showSnackBar(context, 'Copied to clipboard');
  }
  
  static void openUrl(String url) {
    // Note: You'll need to add url_launcher package
    // launchUrl(Uri.parse(url));
  }
}
