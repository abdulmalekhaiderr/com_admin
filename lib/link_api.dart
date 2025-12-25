class AppLink{
  static const String server1      = "http://192.168.100.11/ecommerapp";
  static const String imagestatic      = "http://192.168.100.11/ecommerapp/upload";
  // ============================ images =============================
  static const String     imagecategories  = "$imagestatic/categories/";
  static const String     imageitems  = "$imagestatic/items";

  // ============================ images =============================
  static const String tests        = "$server1/test.php";
  static const String notification        = "$server1/notification.php";
  //============================= auth =================================
  static const String signUp       = "$server1/admin/auth/signup.php";
  static const String verfityCode  = "$server1/admin/auth/verfitycode.php";
  static const String loginphp     = "$server1/admin/auth/login.php";
  static const String resSend     = "$server1/admin/auth/resend.php";
  // static const String restPassword = "$server1/auth/login.php";
//============================= Foregetpassword =================================
  static const String checkemail              = "$server1/fergetpassword/checkemail.php";
  static const String reserPassword           = "$server1/fergetpassword/restpassword.php";
  static const String verfityCodeResePass     = "$server1/fergetpassword/verfitycodepassword.php";
//================================= home ===================================
  static const String homePage              = "$server1/home.php";
  // =============================== items =========================
  static const String items              = "$server1/item/item.php";
  static const String itemsSearch              = "$server1/item/search.php";
// checkout
  static const String checkout            = "$server1/admin/order/checkout.php";
//  ===================================== orders ===========================
  static const String viewordespending            = "$server1/admin/orders/viewpending.php";
  static const String vieworderarchive            = "$server1/admin/orders/archive.php";
  static const String vieworderaraccepted            = "$server1/admin/orders/viewaccepted.php";
  static const String orderprepare          = "$server1/admin/orders/prepare.php";
  static const String orderapprove           = "$server1/admin/orders/approve.php";
  static const String orderarDatails            = "$server1/admin/orders/datail.php";
  // static const String orderarAccepted            = "$server1/admin/order/accepted.php";
  static const String orderarDone            = "$server1/admin/orders/done.php";

// =============================== items =========================
  static const String itemsview              = "$server1/admin/items/view.php";
  static const String itemsadd             = "$server1/admin/items/add.php";
  static const String itemsedit             = "$server1/admin/items/edit.php";
  static const String itemsedelelte         = "$server1/admin/items/delete.php";
  // =============================== categories =========================
  static const String categoriesview              = "$server1/admin/categories/view.php";
  static const String categoriesadd             = "$server1/admin/categories/add.php";
  static const String categoriesedit             = "$server1/admin/categories/edit.php";
  static const String categoriesdelete            = "$server1/admin/categories/delete.php";

}