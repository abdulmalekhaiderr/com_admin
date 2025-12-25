class ItemsModel {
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
  double? itemPriceDiscount;
  int? categoriesId;
  String? categoriesName;
  String? categoriesNameAr;
  String? categoriesImage;
  String? categoriesDatatime;
  int? favorite;


  ItemsModel(
      {this.itemId,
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
        this.categoriesId,
        this.categoriesName,
        this.categoriesNameAr,
        this.categoriesImage,
        this.categoriesDatatime,
        this.itemPriceDiscount,
      this.favorite
      });

  ItemsModel.fromJson(Map<String, dynamic> json) {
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
    itemPriceDiscount = json['itempricedescount'];
    categoriesId = json['categories_id'];
    categoriesName = json['categories_name'];
    categoriesNameAr = json['categories_name_ar'];
    categoriesImage = json['categories_image'];
    categoriesDatatime = json['categories_datatime'];
    favorite = json['favorite'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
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
    data['categories_id'] = this.categoriesId;
    data['categories_name'] = this.categoriesName;
    data['categories_name_ar'] = this.categoriesNameAr;
    data['categories_image'] = this.categoriesImage;
    data['categories_datatime'] = this.categoriesDatatime;
    data['favorite'] = this.favorite;
    return data;
  }
}