class GetCustomerModel {
  bool? success;
  int? status;
  String? message;
  List<Data>? data;
  String? timestamp;

  GetCustomerModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  GetCustomerModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];

    final dynamic jsonData = json['data'];

    if (jsonData is List) {
      data = jsonData
          .whereType<Map>()
          .map(
            (v) => Data.fromJson(
          Map<String, dynamic>.from(v),
        ),
      )
          .toList();
    } else if (jsonData is Map) {
      data = [
        Data.fromJson(
          Map<String, dynamic>.from(jsonData),
        ),
      ];
    } else {
      data = [];
    }

    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['success'] = success;
    data['status'] = status;
    data['message'] = message;

    if (this.data != null) {
      data['data'] = this.data!
          .map((v) => v.toJson())
          .toList();
    }

    data['timestamp'] = timestamp;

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

  Data({
    this.id,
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
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    name = json['name']?.toString();
    gstin = json['gstin']?.toString();
    state = json['state']?.toString();
    contact = json['contact']?.toString();
    mobile = json['mobile']?.toString();
    email = json['email']?.toString();

    creditPeriod = json['credit_period'] is int
        ? json['credit_period']
        : int.tryParse(
      json['credit_period']?.toString() ?? '',
    );

    openingBalance = double.tryParse(
      (json['opening_balance'] ?? json['openingBalance'])?.toString() ?? '',
    );

    notes = json['notes']?.toString();

    rcmApplicable = json['rcm_applicable'];

    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['name'] = name;
    data['gstin'] = gstin;
    data['state'] = state;
    data['contact'] = contact;
    data['mobile'] = mobile;
    data['email'] = email;
    data['credit_period'] = creditPeriod;
    data['opening_balance'] = openingBalance;
    data['notes'] = notes;
    data['rcm_applicable'] = rcmApplicable;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;

    return data;
  }
}
