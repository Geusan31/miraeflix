class ApiConstants {
  // Base URLs
  static const String baseUrl = 'https://api.miraeflix.com/v1';
  static const String imageBaseUrl = 'https://image.miraeflix.com';
  static const String videoBaseUrl = 'https://video.miraeflix.com';

  // Endpoints - Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String googleAuth = '/auth/google';

  // Endpoints - Drama
  static const String trendingDramas = '/dramas/trending';
  static const String popularDramas = '/dramas/popular';
  static const String recommendedDramas = '/dramas/recommended';
  static const String dramaDetail = '/dramas';
  static const String dramasByCountry = '/dramas/country';
  static const String dramasByGenre = '/dramas/genre';
  static const String newRelease = '/dramas/new';

  // Endpoints - Search
  static const String search = '/search';
  static const String searchSuggestions = '/search/suggestions';

  // Endpoints - Episodes
  static const String episodes = '/episodes';
  static const String episodeDetail = '/episodes';

  // Endpoints - Video
  static const String videoStream = '/video/stream';
  static const String videoQualities = '/video/qualities';
  static const String subtitles = '/video/subtitles';

  // Endpoints - User
  static const String profile = '/user/profile';
  static const String updateProfile = '/user/profile';
  static const String watchHistory = '/user/watch-history';
  static const String watchlist = '/user/watchlist';
  static const String favorites = '/user/favorites';
  static const String continueWatching = '/user/continue-watching';

  // Endpoints - Categories
  static const String genres = '/categories/genres';
  static const String countries = '/categories/countries';
  static const String years = '/categories/years';

  // Endpoints - Comments & Reviews
  static const String comments = '/comments';
  static const String reviews = '/reviews';
  static const String ratings = '/ratings';

  // API Headers
  static const String contentType = 'application/json';
  static const String accept = 'application/json';

  // Timeouts
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;

  // Countries
  static const List<String> supportedCountries = [
    'Korea',
    'China',
    'Japan',
    'Thailand',
    'Taiwan',
    'Philippines',
  ];

  // Video Quality Options
  static const List<String> videoQuality = ['360p', '480p', '720p', '1080p'];
}
