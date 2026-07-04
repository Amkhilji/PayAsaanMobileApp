class RegistrationModel {
  bool? isSuccess;
  String? error;
  Data? data;
  String? message;
  bool? isconfirm;

  RegistrationModel(
      {this.isSuccess, this.error, this.data, this.message, this.isconfirm});

  RegistrationModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['isSuccess'];
    error = json['error'] ?? "";
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'] ?? "Registration Successful";
    isconfirm = json['isconfirm'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isSuccess'] = this.isSuccess;
    data['error'] = this.error;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    data['isconfirm'] = this.isconfirm;
    return data;
  }
}

class Data {
  String? firstName;
  String? lastName;
  String? address;
  bool? isConsumer;
  bool? registerAndLogin;
  int? provinceId;
  String? email;
  String? phone;
  bool? isEmailVerified;
  bool? isPhoneVerified;
  String? password;
  String? confirmPassword;

  Data(
      {this.firstName,
      this.lastName,
      this.address,
      this.isConsumer,
      this.registerAndLogin,
      this.provinceId,
      this.email,
      this.phone,
      this.isEmailVerified,
      this.isPhoneVerified,
      this.password,
      this.confirmPassword});

  Data.fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    lastName = json['lastName'];
    address = json['address'];
    isConsumer = json['isConsumer'];
    registerAndLogin = json['registerAndLogin'];
    provinceId = json['provinceId'];
    email = json['email'];
    phone = json['phone'];
    isEmailVerified = json['isEmailVerified'];
    isPhoneVerified = json['isPhoneVerified'];
    password = json['password'];
    confirmPassword = json['confirmPassword'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['address'] = this.address;
    data['isConsumer'] = this.isConsumer;
    data['registerAndLogin'] = this.registerAndLogin;
    data['provinceId'] = this.provinceId;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['isEmailVerified'] = this.isEmailVerified;
    data['isPhoneVerified'] = this.isPhoneVerified;
    data['password'] = this.password;
    data['confirmPassword'] = this.confirmPassword;
    return data;
  }
}
