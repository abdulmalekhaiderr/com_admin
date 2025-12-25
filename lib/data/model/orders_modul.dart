class OrderModul {
  int? orderRating;
  int? orderId;
  int? orderUsersid;
  int? orderAddress;
  int? orderType;
  int? orderPricedelivery;
  double? orderTotalprice;
  int? orderPrice;
  int? orderCoupon;
  String? orderNoterating;
  String? orderDatatime;
  int? orderPayment;
  int? orderStatus;
  int? addressId;
  int? addressUserid;
  String? addressName;
  String? addressCity;
  String? addressStree;
  double? addressLat;
  double? addressLong;

  OrderModul(
      {this.orderId,
        this.orderUsersid,
        this.orderAddress,
        this.orderType,
        this.orderPricedelivery,
        this.orderTotalprice,
        this.orderPrice,
        this.orderCoupon,
        this.orderRating,
        this.orderNoterating,
        this.orderDatatime,
        this.orderPayment,
        this.orderStatus,
        this.addressId,
        this.addressUserid,
        this.addressName,
        this.addressCity,
        this.addressStree,
        this.addressLat,
        this.addressLong});

  OrderModul.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderUsersid = json['order_usersid'];
    orderAddress = json['order_address'];
    orderType = json['order_type'];
    orderPricedelivery = json['order_pricedelivery'];
    orderTotalprice = json['order_totalprice'];
    orderPrice = json['order_price'];
    orderCoupon = json['order_coupon'];
    orderRating = json['order_rating'];
    orderNoterating = json['order_noterating'];
    orderDatatime = json['order_datatime'];
    orderPayment = json['order_payment'];
    orderStatus = json['order_status'];
    addressId = json['address_id'];
    addressUserid = json['address_userid'];
    addressName = json['address_name'];
    addressCity = json['address_city'];
    addressStree = json['address_stree'];
    addressLat = json['address_lat'];
    addressLong = json['address_long'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['order_usersid'] = this.orderUsersid;
    data['order_address'] = this.orderAddress;
    data['order_type'] = this.orderType;
    data['order_pricedelivery'] = this.orderPricedelivery;
    data['order_totalprice'] = this.orderTotalprice;
    data['order_price'] = this.orderPrice;
    data['order_coupon'] = this.orderCoupon;
    data['order_rating'] = this.orderRating;
    data['order_noterating'] = this.orderNoterating;
    data['order_datatime'] = this.orderDatatime;
    data['order_payment'] = this.orderPayment;
    data['order_status'] = this.orderStatus;
    data['address_id'] = this.addressId;
    data['address_userid'] = this.addressUserid;
    data['address_name'] = this.addressName;
    data['address_city'] = this.addressCity;
    data['address_stree'] = this.addressStree;
    data['address_lat'] = this.addressLat;
    data['address_long'] = this.addressLong;
    return data;
  }
}
