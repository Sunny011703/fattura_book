class GetConsumerDetailsModel {
  bool? success;
  int? status;
  String? message;
  Data? data;
  String? timestamp;

  GetConsumerDetailsModel(
      {this.success, this.status, this.message, this.data, this.timestamp});

  GetConsumerDetailsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['timestamp'] = this.timestamp;
    return data;
  }
}

class Data {
  String? id;
  String? name;
  String? gstin;
  String? state;
  String? contact;
  String? mobile;
  String? email;
  int? creditPeriod;
  double? openingBalance;
  String? notes;
  bool? rcmApplicable;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.name,
        this.gstin,
        this.state,
        this.contact,
        this.mobile,
        this.email,
        this.creditPeriod,
        this.openingBalance,
        this.notes,
        this.rcmApplicable,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    gstin = json['gstin'];
    state = json['state'];
    contact = json['contact'];
    mobile = json['mobile'];
    email = json['email'];
    creditPeriod = json['credit_period'];
    openingBalance = double.tryParse(
      (json['opening_balance'] ?? json['openingBalance'])?.toString() ?? '',
    );
    notes = json['notes'];
    rcmApplicable = json['rcm_applicable'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['gstin'] = this.gstin;
    data['state'] = this.state;
    data['contact'] = this.contact;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['credit_period'] = this.creditPeriod;
    data['opening_balance'] = openingBalance;
    data['notes'] = this.notes;
    data['rcm_applicable'] = this.rcmApplicable;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
