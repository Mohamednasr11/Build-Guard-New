class ApiEndpoints {
  static const String baseUrl = 'https://bonyankop.runasp.net';
  static const String signUp = '$baseUrl/api/User/signup';
  static const String logIn = '$baseUrl/api/User/login';
  static const String socialLoginWithGoogle = '$baseUrl/api/User/social-login';
  static const String logout = '/api/User/logout';
  static const String verify = '/api/User/verify';
  static const String resetPassword = '/api/User/reset-password';
  static const String createProviderAccount = '$baseUrl/api/ProviderProfile';
}

class ApiErrors {
  static const String noContent = "لا يوجد محتوى";
  static const String badRequest = "طلب غير صحيح، حاول مرة أخرى";
  static const String forbidden = "ليس لديك صلاحية الوصول";
  static const String unauthorized = "غير مصرح لك بالدخول";
  static const String notFound = "الصفحة غير موجودة";
  static const String internalServerError = "خطأ داخلي في السيرفر";
  static const String connectTimeout = "انتهت مهلة الاتصال";
  static const String cancel = "تم إلغاء الطلب";
  static const String receiveTimeout = "انتهت مهلة استقبال البيانات";
  static const String sendTimeout = "انتهت مهلة إرسال البيانات";
  static const String cacheError = "خطأ في التخزين المؤقت";
  static const String noInternetConnection = "لا يوجد اتصال بالإنترنت";
  static const String defaultError = "حدث خطأ ما، حاول لاحقاً";
  static const String unknownError = "خطأ غير معروف";
  static const String success = "تمت العملية بنجاح";
  static const String apiLogicError = "خطأ في منطق البيانات";
}

class ResponseCode {
  static const int success = 200;
  static const int noContent = 201;
  static const int badRequest = 400;
  static const int unauthorized = 401;
  static const int forbidden = 403;
  static const int notFound = 404;
  static const int apiLogicError = 422;
  static const int internalServerError = 500;
  static const int connectTimeout = 501;
  static const int cancel = 502;
  static const int receiveTimeout = 503;
  static const int sendTimeout = 504;
  static const int cacheError = 505;
  static const int noInternetConnection = 506;
  static const int defaultError = 507;
  static const int unknownError = 508;
}

class ResponseMessage {
  static const String noContent = ApiErrors.noContent;
  static const String badRequest = ApiErrors.badRequest;
  static const String forbidden = ApiErrors.forbidden;
  static const String unauthorized = ApiErrors.unauthorized;
  static const String notFound = ApiErrors.notFound;
  static const String internalServerError = ApiErrors.internalServerError;
  static const String connectTimeout = ApiErrors.connectTimeout;
  static const String cancel = ApiErrors.cancel;
  static const String receiveTimeout = ApiErrors.receiveTimeout;
  static const String sendTimeout = ApiErrors.sendTimeout;
  static const String cacheError = ApiErrors.cacheError;
  static const String noInternetConnection = ApiErrors.noInternetConnection;
  static const String defaultError = ApiErrors.defaultError;
  static const String unknownError = ApiErrors.unknownError;
  static const String success = ApiErrors.success;
  static const String apiLogicError = ApiErrors.apiLogicError;
}
