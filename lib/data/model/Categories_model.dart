class CategoriesModel {
  int? _categoriesId;
  String? _categoriesName;
  String? _categoriesNameAr;
  String? _categoriesImage;
  String? _categoriesDatatime;

  CategoriesModel({
    int? categoriesId,
    String? categoriesName,
    String? categoriesNameAr,
    String? categoriesImage,
    String? categoriesDatatime,
  }) {
    if (categoriesId != null) {
      this._categoriesId = categoriesId;
    }
    if (categoriesName != null) {
      this._categoriesName = categoriesName;
    }
    if (categoriesNameAr != null) {
      this._categoriesNameAr = categoriesNameAr;
    }
    if (categoriesImage != null) {
      this._categoriesImage = categoriesImage;
    }
    if (categoriesDatatime != null) {
      this._categoriesDatatime = categoriesDatatime;
    }
  }

  int? get categoriesId => _categoriesId;

  set categoriesId(int? categoriesId) => _categoriesId = categoriesId;

  String? get categoriesName => _categoriesName;

  set categoriesName(String? categoriesName) =>
      _categoriesName = categoriesName;

  String? get categoriesNameAr => _categoriesNameAr;

  set categoriesNameAr(String? categoriesNameAr) =>
      _categoriesNameAr = categoriesNameAr;

  String? get categoriesImage => _categoriesImage;

  set categoriesImage(String? categoriesImage) =>
      _categoriesImage = categoriesImage;

  String? get categoriesDatatime => _categoriesDatatime;

  set categoriesDatatime(String? categoriesDatatime) =>
      _categoriesDatatime = categoriesDatatime;

  CategoriesModel.fromJson(Map<String, dynamic> json) {
    _categoriesId = json['categories_id'];
    _categoriesName = json['categories_name'];
    _categoriesNameAr = json['categories_name_ar'];
    _categoriesImage = json['categories_image'];
    _categoriesDatatime = json['categories_datatime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['categories_id'] = this._categoriesId;
    data['categories_name'] = this._categoriesName;
    data['categories_name_ar'] = this._categoriesNameAr;
    data['categories_image'] = this._categoriesImage;
    data['categories_datatime'] = this._categoriesDatatime;
    return data;
  }
}
