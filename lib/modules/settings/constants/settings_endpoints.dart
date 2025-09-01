class SettingsApiEndpoints {
  static const String baseUrl = '/api/settings';
  
  // GET endpoints
  static const String list = '$baseUrl/list';
  static String detail(String id) => '$baseUrl/$id';
  
  // POST endpoints
  static const String create = baseUrl;
  
  // PUT endpoints
  static String update(String id) => '$baseUrl/$id';
  
  // DELETE endpoints
  static String delete(String id) => '$baseUrl/$id';
  
  // Additional endpoints
  static const String search = '$baseUrl/search';
  static String filter(Map<String, String> params) {
    final queryString = params.entries
        .map((e) => '${e.key}=${e.value}')
        .join('&');
    return '$baseUrl/filter?$queryString';
  }
}
