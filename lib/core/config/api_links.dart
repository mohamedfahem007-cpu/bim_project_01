class ApiLinks {
  // ============================
  // BASE URL
  // ============================
  static const String baseUrl = "https://businessinmap.com/testing/";
  static const String publicUrl = "${baseUrl}public/";

  // ============================
  // AUTH
  // ============================
  static const String login = "api/v1/login";
  static const String register = "api/v1/register";
  static const String forgotPassword = "api/v1/password/forgot";
  static const String checkPassword = "api/v1/password/check";
  static const String resetPassword = "api/v1/password/reset";

  // ============================
  // PROFILE
  // ============================
  static const String profile = "api/v1/profile";
  static const String updateProfile = "api/v1/profile/update";
  static const String information = "api/v1/profile/information";

  // ============================
  // POSTS
  // ============================
  static const String getPosts = "api/v1/get/posts";
  static const String posts = "api/v1/get/posts";
  static const String storePosts = "api/v1/posts/store";
  static const String post = "api/v1/posts";
  static const String like = "api/v1/post/like";

  // ============================
  // COMMENTS
  // ============================
  static const String comments = "api/v1/comments";
  static const String storeComments = "api/v1/comments/store";

  // ============================
  // ALBUMS
  // ============================
  static const String albums = "api/v1/albums";
  static const String storeAlbums = "api/v1/albums/store";

  // ============================
  // SPONSORS / ADS
  // ============================
  static const String sliderAds = "api/v1/get/paid/sponsors";
  static const String sponsors = "api/v1/sponsors";
  static const String sponsor = "api/v1/sponsor";
  static const String storeAds = "api/v1/post/ads";
  static const String advertisements = "api/v1/get/free/advertisements";

  // ============================
  // JOBS
  // ============================
  static const String jobs = "api/v1/get/jobs";
  static const String applyJob = "api/v1/job/apply";
  static const String getApplies = "api/v1/applies/list";

  // ============================
  // FOLLOW / TARGET (Business + Categories)
  // ============================
  static const String followCategory = "api/v1/follow/categories";
  static const String targetCategory = "api/v1/target/categories";
  static const String followBusiness = "api/v1/follow/user";
  static const String targetBusiness = "api/v1/target/user";

  // Business list
  static const String getBusiness = "api/v1/get/business/list";

  // ============================
  // RATING
  // ============================
  static const String rate = "api/v1/user/rate";

  // ============================
  // GENERAL
  // ============================
  static const String general = "api/v1/general/info";
  static const String about = "api/v1/general/about-app";
  static const String share = "api/v1/share";

  // ============================
  // LOCATION
  // ============================
  static const String countries = "api/v1/countries";
  static const String cities = "api/v1/cities";

  // ============================
  // PAYMENT
  // ============================
  static const String subscription = "api/v1/payment/subscription";
  static const String paymentFawry =
      "api/v1/generate/fawry/payment/subscription";
  static const String paymentCharge = "api/v1/fawry/payment/charge/account";
  static const String paymentCashU = "api/v1/payment/cashu/online";
  static const String transfer = "api/v1/payment/transfer";

  // ============================
  // BALANCE
  // ============================
  static const String balance = "api/v1/total/user/balance";

  // ============================
  // COUPON
  // ============================
  static const String coupon = "api/v1/coupon/discount";

  // ============================
  // CURRENCY CONVERTER
  // ============================
  static const String currencyConverter = "api/v1/currency/converter";

  // ============================
  // NOTIFICATIONS
  // ============================
  static const String notifications = "api/v1/notifications";
  static const String notificationsCount = "api/v1/notifications/count";

  // ============================
  // UPLOADS
  // ============================
  static const String uploadImage = "api/v1/upload/image";
}
