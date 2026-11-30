class GetDispathOrdersModel {
  bool? success;
  int? status;
  String? message;
  List<Data>? data;
  String? timestamp;

  GetDispathOrdersModel(
      {this.success, this.status, this.message, this.data, this.timestamp});

  GetDispathOrdersModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['timestamp'] = this.timestamp;
    return data;
  }
}

class Data {
  String? id;
  String? number;
  String? salesOrderId;
  String? customerId;
  String? customerNameSnapshot;
  String? dispatchDate;
  String? status;
  Null? dispatchedThrough;
  Null? vehicleNo;
  Null? destination;
  Null? deliveryNote;
  Null? termsOfDelivery;
  String? notes;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.number,
        this.salesOrderId,
        this.customerId,
        this.customerNameSnapshot,
        this.dispatchDate,
        this.status,
        this.dispatchedThrough,
        this.vehicleNo,
        this.destination,
        this.deliveryNote,
        this.termsOfDelivery,
        this.notes,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    number = json['number'];
    salesOrderId = json['sales_order_id'];
    customerId = json['customer_id'];
    customerNameSnapshot = json['customer_name_snapshot'];
    dispatchDate = json['dispatch_date'];
    status = json['status'];
    dispatchedThrough = json['dispatched_through'];
    vehicleNo = json['vehicle_no'];
    destination = json['destination'];
    deliveryNote = json['delivery_note'];
    termsOfDelivery = json['terms_of_delivery'];
    notes = json['notes'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['number'] = this.number;
    data['sales_order_id'] = this.salesOrderId;
    data['customer_id'] = this.customerId;
    data['customer_name_snapshot'] = this.customerNameSnapshot;
    data['dispatch_date'] = this.dispatchDate;
    data['status'] = this.status;
    data['dispatched_through'] = this.dispatchedThrough;
    data['vehicle_no'] = this.vehicleNo;
    data['destination'] = this.destination;
    data['delivery_note'] = this.deliveryNote;
    data['terms_of_delivery'] = this.termsOfDelivery;
    data['notes'] = this.notes;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
