class ApiConstant
{
  // Override with --dart-define=API_BASE_URL=<url> (default is the hosted shop-api).
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://shop-api-rtk0.onrender.com/api/',
  );

  static const String signIn = 'login';

  static const String signUp = 'register';

  static const String banner = 'home';

  static const String product = 'home';

  static const String categories = 'categories';

  static const String getDataProfile = 'profile';

  static const String updateProfile = 'update-profile';

  static const String getNotifications = 'notifications';

  static const String addFavorite = 'favorites';

  static const String getFavorite = 'favorites';

  static const String addCart = 'carts';

  static const String getCart = 'carts';

  static const String addOrder = 'orders';

  static const String getOrder = 'orders';

  static const String logOut = 'logout';

  static const String search = 'products/search';

  static const String addComplaint = 'complaints';




  static  String getProductDetails(int productId) => 'products/$productId';

  static  String getCategoriesDetails(int categoriesId) => 'categories/$categoriesId';

  static  String updateCart(int productId) => 'carts/$productId';


  static  String canselOrder(int orderId) => 'orders/$orderId/cancel';


  static  String searchInGoogleMaps = 'https://maps.googleapis.com/maps/api/place/autocomplete/json';


  static  String placeDetailsInGoogleMaps = 'https://maps.googleapis.com/maps/api/place/details/json';

  // Pass at build/run time: --dart-define=GOOGLE_MAPS_API_KEY=<your key>
  static const String apiKeyGoogleMaps = String.fromEnvironment('GOOGLE_MAPS_API_KEY');



}