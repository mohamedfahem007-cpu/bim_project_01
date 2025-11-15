class AppLink {
  static const String baseUrl = "https://businessinmap.com/testing/";
  static const String image = "${baseUrl}public/uploads/";

  // Auth
  static const String login = "api/v1/login";
  static const String register = "api/v1/register";
  static const String profile = "api/v1/profile";
  static const String updateProfile = "api/v1/profile/update";

  // Categories & Subcategories
  static const String categories = "api/v1/categories";
  static const String category = "api/v1/category";
  static const String subCategories =
      "api/v1/get/subcategories"; // مثال إن احتجت

  // Posts & Ads
  static const String getPosts = "api/v1/get/posts";
  static const String storePosts = "api/v1/posts/store";
  static const String post = "api/v1/posts";

  // Like / Comments
  static const String like = "api/v1/post/like";
  static const String comments = "api/v1/comments";
  static const String storeComments = "api/v1/comments/store";

  // Albums / Images
  static const String uploadImage = "api/v1/upload/image";
  static const String albums = "api/v1/albums";
  static const String storeAlbums = "api/v1/albums/store";

  // Jobs / Applies
  static const String jobs = "api/v1/get/jobs";
  static const String applyJob = "api/v1/job/apply";
  static const String getApplies = "api/v1/applies/list";

  // Payment & Subscription
  static const String subscription = "api/v1/payment/subscription";
  static const String payment = "api/v1/generate/fawry/payment/subscription";
  static const String paymentCharge = "api/v1/fawry/payment/charge/account";

  // Follow / Target
  static const String followCategory = "api/v1/follow/categories";
  static const String targetCategory = "api/v1/target/categories";
  static const String followBusiness = "api/v1/follow/user";
  static const String targetBusiness = "api/v1/target/user";

  // Business & Info
  static const String getBusiness = "api/v1/get/business/list";
  static const String information = "api/v1/profile/information";
  static const String about = "api/v1/general/about-app";

  // Notifications & Transactions
  static const String notifications = "api/v1/notifications";
  static const String notificationsCount = "api/v1/notifications/count";
  static const String transactions = "api/v1/transactions";

  // Countries / Cities
  static const String countries = "api/v1/countries";
  static const String cities = "api/v1/cities";

  // Misc
  static const String share = "api/v1/share";
  static const String general = "api/v1/general/info";
  static const String coupon = "api/v1/coupon/discount";
  static const String balance = "api/v1/total/user/balance";
  static const String rate = "api/v1/user/rate";

  // Password
  static const String forgotPassword = "api/v1/password/forgot";
  static const String checkPassword = "api/v1/password/check";
  static const String resetPassword = "api/v1/password/reset";
}
