class RouteNames {
  // Splash
  static const String splash = '/';
  
  // Auth
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  
  // Main Navigation
  static const String home = '/home';
  static const String search = '/search';
  static const String library = '/library';
  static const String profile = '/profile';
  
  // Drama
  static const String dramaDetail = '/drama/:id';
  static const String dramaByCountry = '/drama/country/:country';
  static const String dramaByGenre = '/drama/genre/:genre';
  static const String allDramas = '/dramas/all';
  
  // Video Player
  static const String videoPlayer = '/player/:dramaId/:episodeId';
  
  // Search
  static const String searchResults = '/search/results';
  
  // Library
  static const String watchlist = '/library/watchlist';
  static const String watchHistory = '/library/history';
  static const String favorites = '/library/favorites';
  static const String downloads = '/library/downloads';
  
  // Profile
  static const String editProfile = '/profile/edit';
  static const String settings = '/profile/settings';
  static const String about = '/profile/about';
  static const String termsOfService = '/profile/terms';
  static const String privacyPolicy = '/profile/privacy';
  
  // Helper methods to generate routes with params
  static String dramaDetailWithId(String id) => '/drama/$id';
  static String dramaByCountryWithCountry(String country) => '/drama/country/$country';
  static String dramaByGenreWithGenre(String genre) => '/drama/genre/$genre';
  static String videoPlayerWithIds(String dramaId, String episodeId) => '/player/$dramaId/$episodeId';
}