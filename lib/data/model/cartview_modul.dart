class cart_view_modul {
  double? itemPricesum;
  int? countitem;
  int? itemId;
  String? itemName;
  String? itemNameAr;
  String? itemDesc;
  String? itemDescAr;
  String? itemImage;
  int? itemCount;
  int? itemActiv;
  int? itemDescount;
  String? itemData;
  int? itemCat;
  double? itemPrice;
  int? cartId;
  int? cartUserid;
  int? cartItemid;

  cart_view_modul(
      {this.itemPricesum,
        this.countitem,
        this.itemId,
        this.itemName,
        this.itemNameAr,
        this.itemDesc,
        this.itemDescAr,
        this.itemImage,
        this.itemCount,
        this.itemActiv,
        this.itemDescount,
        this.itemData,
        this.itemCat,
        this.itemPrice,
        this.cartId,
        this.cartUserid,
        this.cartItemid});

  cart_view_modul.fromJson(Map<String, dynamic> json) {
    itemPricesum = json['itemPricesum'];
    countitem = json['countitem'];
    itemId = json['item_id'];
    itemName = json['item_name'];
    itemNameAr = json['item_name_ar'];
    itemDesc = json['item_desc'];
    itemDescAr = json['item_desc_ar'];
    itemImage = json['item_image'];
    itemCount = json['item_count'];
    itemActiv = json['item_activ'];
    itemDescount = json['item_descount'];
    itemData = json['item_data'];
    itemCat = json['item_cat'];
    itemPrice = json['item_price'];
    cartId = json['cart_id'];
    cartUserid = json['cart_userid'];
    cartItemid = json['cart_itemid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['itemPricesum'] = this.itemPricesum;
    data['countitem'] = this.countitem;
    data['item_id'] = this.itemId;
    data['item_name'] = this.itemName;
    data['item_name_ar'] = this.itemNameAr;
    data['item_desc'] = this.itemDesc;
    data['item_desc_ar'] = this.itemDescAr;
    data['item_image'] = this.itemImage;
    data['item_count'] = this.itemCount;
    data['item_activ'] = this.itemActiv;
    data['item_descount'] = this.itemDescount;
    data['item_data'] = this.itemData;
    data['item_cat'] = this.itemCat;
    data['item_price'] = this.itemPrice;
    data['cart_id'] = this.cartId;
    data['cart_userid'] = this.cartUserid;
    data['cart_itemid'] = this.cartItemid;
    return data;
  }
}

// class cartview_modul {
//   int? itemPricesum;
//   int? countitem;
//   int? itemId;
//   String? itemName;
//   String? itemNameAr;
//   String? itemDesc;
//   String? itemDescAr;
//   String? itemImage;
//   int? itemCount;
//   int? itemActiv;
//   int? itemDescount;
//   String? itemData;
//   int? itemCat;
//   int? itemPrice;
//   int? cartId;
//   int? cartUserid;
//   int? cartItemid;
//
//   cartview_modul(
//       {this.itemPricesum,
//         this.countitem,
//         this.itemId,
//         this.itemName,
//         this.itemNameAr,
//         this.itemDesc,
//         this.itemDescAr,
//         this.itemImage,
//         this.itemCount,
//         this.itemActiv,
//         this.itemDescount,
//         this.itemData,
//         this.itemCat,
//         this.itemPrice,
//         this.cartId,
//         this.cartUserid,
//         this.cartItemid});
//
//   cartview_modul.fromJson(Map<String, dynamic> json) {
//     itemPricesum = json['itemPricesum'];
//     countitem = json['countitem'];
//     itemId = json['item_id'];
//     itemName = json['item_name'];
//     itemNameAr = json['item_name_ar'];
//     itemDesc = json['item_desc'];
//     itemDescAr = json['item_desc_ar'];
//     itemImage = json['item_image'];
//     itemCount = json['item_count'];
//     itemActiv = json['item_activ'];
//     itemDescount = json['item_descount'];
//     itemData = json['item_data'];
//     itemCat = json['item_cat'];
//     itemPrice = json['item_price'];
//     cartId = json['cart_id'];
//     cartUserid = json['cart_userid'];
//     cartItemid = json['cart_itemid'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['itemPricesum'] = this.itemPricesum;
//     data['countitem'] = this.countitem;
//     data['item_id'] = this.itemId;
//     data['item_name'] = this.itemName;
//     data['item_name_ar'] = this.itemNameAr;
//     data['item_desc'] = this.itemDesc;
//     data['item_desc_ar'] = this.itemDescAr;
//     data['item_image'] = this.itemImage;
//     data['item_count'] = this.itemCount;
//     data['item_activ'] = this.itemActiv;
//     data['item_descount'] = this.itemDescount;
//     data['item_data'] = this.itemData;
//     data['item_cat'] = this.itemCat;
//     data['item_price'] = this.itemPrice;
//     data['cart_id'] = this.cartId;
//     data['cart_userid'] = this.cartUserid;
//     data['cart_itemid'] = this.cartItemid;
//     return data;
//   }
// }