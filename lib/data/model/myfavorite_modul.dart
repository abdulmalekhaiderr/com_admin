class MyfavoriteModul {
  int? favoriteId;
  int? favoriteUseid;
  int? favoriteItemid;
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
  int? userId;

  MyfavoriteModul(
      {this.favoriteId,
        this.favoriteUseid,
        this.favoriteItemid,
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
        this.userId});

  MyfavoriteModul.fromJson(Map<String, dynamic> json) {
    favoriteId = json['favorite_id'];
    favoriteUseid = json['favorite_useid'];
    favoriteItemid = json['favorite_itemid'];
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
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['favorite_id'] = this.favoriteId;
    data['favorite_useid'] = this.favoriteUseid;
    data['favorite_itemid'] = this.favoriteItemid;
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
    data['user_id'] = this.userId;
    return data;
  }
}