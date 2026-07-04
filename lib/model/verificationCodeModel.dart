class VerficationCodeModel {
  bool? isSuccess;
  String? error;
  String? data;
  String? message;
  bool? isconfirm;

  VerficationCodeModel(
      {this.isSuccess, this.error, this.data, this.message, this.isconfirm});

  VerficationCodeModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['isSuccess'];
    error = json['error'] ?? "";
    data = json['data'] ?? "";
    message = json['message'] ?? "";
    isconfirm = json['isconfirm'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isSuccess'] = this.isSuccess;
    data['error'] = this.error;
    data['data'] = this.data;
    data['message'] = this.message;
    data['isconfirm'] = this.isconfirm;
    return data;
  }
}
