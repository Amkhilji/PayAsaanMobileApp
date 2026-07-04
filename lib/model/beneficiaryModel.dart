class BeneficiaryModel {
  bool? isSuccess;
  String? error;
  List<Data>? data;
  String? message;
  bool? isconfirm;

  BeneficiaryModel(
      {this.isSuccess, this.error, this.data, this.message, this.isconfirm});

  BeneficiaryModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['isSuccess'];
    error = json['error'] ?? "";
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    message = json['message'] ?? "";
    isconfirm = json['isconfirm'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isSuccess'] = this.isSuccess;
    data['error'] = this.error;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    data['isconfirm'] = this.isconfirm;
    return data;
  }
}

class Data {
  int? id;
  String? fullName;
  String? shortName;
  String? ntn;
  String? email;
  String? phone;
  String? extention;
  String? address;
  String? registrationDate;
  String? imageUrl;
  bool? status;

  Data(
      {this.id,
      this.fullName,
      this.shortName,
      this.ntn,
      this.email,
      this.phone,
      this.extention,
      this.address,
      this.registrationDate,
      this.imageUrl,
      this.status});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    shortName = json['shortName'];
    ntn = json['ntn'];
    email = json['email'];
    phone = json['phone'];
    extention = json['extention'] ?? "";
    address = json['address'] ?? "";
    registrationDate = json['registrationDate'] ?? "";
    imageUrl = json['imageUrl'] ?? "";
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['shortName'] = this.shortName;
    data['ntn'] = this.ntn;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['extention'] = this.extention;
    data['address'] = this.address;
    data['registrationDate'] = this.registrationDate;
    data['imageUrl'] = this.imageUrl;
    data['status'] = this.status;
    return data;
  }
}
