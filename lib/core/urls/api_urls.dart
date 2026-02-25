/// All API endpoint URLs for FakeStore API.
class ApiUrls {
  static const String baseUrl = 'https://fakestoreapi.com';

  // Auth
  static const String login = '$baseUrl/auth/login';

  // Products
  static const String products = '$baseUrl/products';
  static const String categories = '$baseUrl/products/categories';

  static String productsByCategory(String category) =>
      '$baseUrl/products/category/$category';

  // Users
  static String user(int id) => '$baseUrl/users/$id';
}
