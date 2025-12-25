class AddressModul {
  int? addressId;
  int? addressUserid;
  String? addressName;
  String? addressCity;
  String? addressStree;
  double? addressLat;
  double? addressLong;

  AddressModul(
      {this.addressId,
        this.addressUserid,
        this.addressName,
        this.addressCity,
        this.addressStree,
        this.addressLat,
        this.addressLong});

  AddressModul.fromJson(Map<String, dynamic> json) {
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