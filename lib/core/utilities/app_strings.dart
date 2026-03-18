class AppStrings {
  // API
  static const String baseUrl = 'purity-market.shop';
  // static const String baseUrl = 'thepurity.000webhostapp.com';
  static const String loginEndPoint = '/purity/api/v1/auth/login.php';
  static const String verifyCodeEndPoint =
      '/purity/api/v1/auth/verify_code.php';
  static const String getDataEndPoint = '/purity/api/v1/auth/get_data.php';
  static const String signupEndPoint = '/purity/api/v1/auth/register.php';
  static const String checkPhoneEndPoint =
      '/purity/api/v1/auth/check_phone.php';
  static const String resetPasswordEndPoint =
      '/purity/api/v1/auth/reset_password.php';
  static const String getProductsEndPoint =
      '/purity/api/v1/product/read_all.php';
  static const String getPackagesEndPoint = '/purity/api/v1/offer/read_all.php';
  static const String getFeatureProductsEndPoint =
      '/purity/api/v1/product/read_feature_products.php';
  static const String getCategoriesEndPoint =
      '/purity/api/v1/category/read_all.php';

  static const String getOilPackagesEndPoint =
      '/purity/api/v1/exchange/read_all_oil_packages.php';
  static const String getInfoEndPoint = '/purity/api/v1/info/get_info.php';

  static const String searchEndPoint = '/purity/api/v1/product/search.php';
  static const String getBannersEndPoint = '/purity/api/v1/banner/read_all.php';
  static const String addExchangeEndPoint =
      '/purity/api/v1/exchange/add_exchange.php';
  static const String getAllExchangesEndPoint =
      '/purity/api/v1/exchange/read_all.php';
  static const String getAllOrdersEndPoint =
      '/purity/api/v1/order/read_all.php';
  static const String getOrderDetailsEndPoint =
      '/purity/api/v1/order/get_order_details.php';
  static const String getAllContactsEndPoint =
      '/purity/api/v1/contact/read_all.php';
  static const String addProductToCartEndPoint =
      '/purity/api/v1/cart/add_product_to_cart.php';
  static const String addPackageToCartEndPoint =
      '/purity/api/v1/cart/add_offer_to_cart.php';
  static const String getCartProductsEndPoint =
      '/purity/api/v1/cart/read_all_product_in_cart.php';
  static const String getWheelProductsEndPoint =
      '/purity/api/v1/product/read_product_wheel.php';
  static const String addOrderEndPoint = '/purity/api/v1/order/add_order_2.php';
  static const String replacePointsEndPoint =
      '/purity/api/v1/auth/replace_points.php';
  //
  static const String coin = 'جنيه';
  static const String pressAgainToClose = 'اضغط مرة أخرى للخروج';

  // App Const Strings
  // Login & Signup Pages
  static const String loginTitle = 'أهلا بيك في بيورتي';
  static const String loginSuccess = 'تم تسجيل الدخول بنجاح';
  static const String loginFail = 'فشل تسجيل الدخول';
  static const String signupTitle = 'تسجيلك مش هياخد وقت';
  static const String signupSuccess = 'تم إنشاء الحساب بنجاح';
  static const String signupFail = 'فشل إنشاء الحساب';
  static const String name = 'الإسم';
  static const String nameExample = 'محمد';
  static const String nameValidate = 'يجب أن يحتوي الإسم على 3 أحرف على الأقل';
  static const String emptyValidate = 'هذا الحقل فارغ، يرجى ملئ البيانات';
  static const String enterPhoneNumber = 'من فضلك ادخل رقم الهاتف';
  static const String phoneNumber = 'رقم الهاتف';
  static const String phoneExample = '01000000000';
  static const String phoneCounteryCode = '+2';
  static const String phoneValidate = 'أدخل رقم موبايل صحيح';
  static const String password = 'كلمة المرور';
  static const String confirmPassword = 'تأكيد كلمة المرور';
  static const String passwordExample = 'كلمة المرور';
  static const String passwordValidate =
      'يجب أن تتضمن كلمة المرور على الأقل 6 أحرف وأرقام';
  static const String confirmPasswordValidate = 'كلمة المرور غير متطابقة';
  static const String inviteCode = 'كود الدعوة';
  static const String inviteCodeExample = 'P00123';
  static const String inviteCodeValidate = 'يجب إدخال كود دعوة صحيح';
  static const String login = 'تسجيل الدخول';
  static const String signup = 'إنشاء حساب جديد';
  static const String rememberMe = 'تذكرني';
  static const String passwordForget = 'نسيت كلمة المرور';
  // Verify Code & Forget PasswordPage
  static const String forgetPassword = 'نسيت كلمة المرور ولايهمك';
  static const String verifyCodeSent = 'تم ارسال كود التفعيل';
  static const String enterverifyCode = 'من فضلك ادخل كود التفعيل';
  static const String verifyCodeSentTo = 'تم ارسال كود التفعيل إلى ';
  static const String verifyCodeSuccess = 'تم تفعيل الحساب بنجاح';
  static const String verifyCodeFailed = 'تأكد من صحة كود التفعيل';
  static const String verify = 'تأكيد';
  static const String verifyCode = 'كود التفعيل';
  static const String continueNext = 'متابعة';
  static const String newPassword = 'كلمة المرور الجديدة';
  static const String confirmNewPassword = 'تأكيد كلمة المرور الجديدة';
  static const String resetPasswordDone = 'تم إستعادة كلمة المرور بنجاح';
  static const String resetPasswordFailed =
      'فشل إستعادة كلمة المرور أعد المحاولة مرة أخرى';
  static const String checkPhoneDone = 'تم الحصول على رقم هاتف صحيح';
  static const String checkPhone = 'تم إدحال رقم هاتف غير صحيح أو أنك غير مسجل';

  // Home Page
  // BottomBar
  static const String home = 'الرئيسية';
  static const String packages = 'الباقات';
  static const String oilExchange = 'تبديل المخلفات';
  static const String cart = 'السلة';
  static const String points = 'النقاط';
  static const String myAccount = 'حسابي';
  static const String myOrders = 'طلباتي';
  static const String privies = 'سياسة الشروط والإستخدام';
  static const String howToUse = 'ازاي نستخدم التطبيق';
  static const String contactUs = 'تواصل معنا';
  static const String logout = 'تسجيل الخروج';
  // Body Home Page
  static const String kilo = 'كيلو';
  static const String contributionTitle =
      'إجمالي مساهمتك  في التخلص من الزيت انقذت';
  static const String waterLiter = 'ألف لتر ماء';
  static const String agricultureWater = 'حماية المياه الزراعية';
  static const String fuel = 'وقود حيوي';
  static const String tree = 'شجرة';
  static const String addToCart = 'إضافة للسلة';
  //Drawer
  static const String drawertitle = 'مع بعض نقدر نحافظ على البيئة';
  static const String earnMorePoints = 'إربح المزيد من النقاط';
  // Search Page
  static const String noResultFound = 'لا يوجد نتائح لهذا البحث';
  static const String searchFor = 'بحث عن :';

  // Exchange Page
  static const String lessQuantity = 'اقل كمية 2 كيلو جرام';
  static const String choiseQuantity = 'اختاري كمية الزيت المتاحة';
  static const String leastIs3 = 'اقل كمية تبدل زيت هي 3 كيلو';
  static const String city = 'المدينة';
  static const String address = 'العنوان';
  static const String location = 'موقعك على الخريطة';
  static const String arriveTime = 'موعد التوصيل';

  // Exchange Done Page
  static const String replaceNow = 'استبدلي الآن';

  // Cart Page
  static const String products = 'المنتجات';
  static const String gifts = 'الهدايا';

  static const String continueToPay = 'متابعة للدفع';
  static const String noProductsInCart = 'لا يوجد عناصر داخل السلة';
  // My Orders Page
  static const String noOrdersInMyOrders = 'لا يوجد طلبات إلى الآن';

  // Order Details Page
  static const String noProductsForOrder = 'لا يوجد عناصر لعمل طلب';
  static const String addProductsInCart = 'من فضلك أضف عناصر داخل السلة أولا';
  static const String arriveAddress = 'عنوان التوصيل';
  static const String edit = 'تعديل';
  static const String add = 'إضافة';
  static const String orderConfirm = 'تأكيد الطلب';
  // static const String productsNum = 'عدد المنتجات';
  static const String packagesNum = 'عدد الباقات';
  static const String num = 'العدد';
  static const String quantity = 'الكمية';
  static const String price = 'السعر';
  static const String oilQuantity = 'كمية الزيت المعروضة';
  static const String totalProductsPrice = 'اجمالي المنتجــات  في السلــة';
  static const String totalOilPrice = 'اجمالي كمية الزيت المعروضه ';
  static const String shippingPrice = 'مصاريف الشحن';
  static const String remainPrice = 'المطلوب دفعه من العميل';

  // Invite Friend Page
  static const String earnInitePoints = 'اربح نقاط عند دعوة صديق';
  static const String replacePointsOnlyProducts =
      'يمكنك استبدال النقاط بمنتجات فقط';

  // Account Page
  static const String addressExample = 'العنوان';
  // static const String addressValidate = '';

  // Local Data
  static const String loginKey = 'LOGIN';
  static const String tokenKey = 'TOKEN';
  static const String userKey = 'USER';
  static const String infoKey = 'INFO';
  static const String phoneKey = 'PHONE';
  static const String nullValue = 'NULL';
  static const String rememberValue = 'REMEMBER';
  static const String orderAddressKey = 'ORDER_ADDRESS';
  static const String orderCityKey = 'ORDER_CITY';
  static const String orderPhoneKey = 'ORDER_PHONE';
  static const String deviceTokenKey = 'DEVICE_TOKEN';

  // messages
  static const String serverFailureMessage = 'من فضلك أعد المحاولة في وقت لاحق';
  static const String emptyCacheFailureMessage = 'لا يوجد بيانات مسجلة';
  static const String offlineFailureMessage =
      'من فضلك تأكد من الإتصال بالإنترنت';
  static const String errorFailureMessage = 'فشلت العملية';
  static const String unexpectedFailureMessage =
      'خطأ غير متوقع، من فضلك أعد المحاولة مرة أخرى';

  static const String exchangeOnlyUsedOil = 'اضغط هنا لو عندك زيت مستعمل فقط';
  static const String exchangeOtherWaste =
      'اضغط هنا لو عندك مخلفات اخري مع الزيت';
}
