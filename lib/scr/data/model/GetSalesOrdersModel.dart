class GetSalesOrdersModel {
  bool? success;
  int? status;
  String? message;
  List<Data>? data;
  String? timestamp;

  GetSalesOrdersModel({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  GetSalesOrdersModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];

    if (json['data'] != null) {
      data = <Data>[];

      if (json['data'] is List) {
        for (var v in json['data']) {
          if (v is Map<String, dynamic>) {
            data!.add(Data.fromJson(v));
          }
        }
      }
    }

    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['success'] = success;
    data['status'] = status;
    data['message'] = message;

    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }

    data['timestamp'] = timestamp;

    return data;
  }
}

class Data {
  String? id;
  String? number;
  String? customerId;
  String? customerNameSnapshot;
  String? orderDate;
  String? expectedDeliveryDate;
  String? status;
  int? taxable;
  int? total;
  String? notes;
  String? source;
  String? sourceRef;
  String? invoiceId;

  // Items ka exact structure confirm nahi hai,
  // isliye dynamic rakha gaya hai.
  List<dynamic>? items;

  String? createdAt;
  String? updatedAt;

  Data({
    this.id,
    this.number,
    this.customerId,
    this.customerNameSnapshot,
    this.orderDate,
    this.expectedDeliveryDate,
    this.status,
    this.taxable,
    this.total,
    this.notes,
    this.source,
    this.sourceRef,
    this.invoiceId,
    this.items,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    number = json['number']?.toString();
    customerId = json['customer_id']?.toString();
    customerNameSnapshot =
        json['customer_name_snapshot']?.toString();
    orderDate = json['order_date']?.toString();
    expectedDeliveryDate =
        json['expected_delivery_date']?.toString();
    status = json['status']?.toString();

    taxable = json['taxable'] is int
        ? json['taxable']
        : int.tryParse(json['taxable']?.toString() ?? '');

    total = json['total'] is int
        ? json['total']
        : int.tryParse(json['total']?.toString() ?? '');

    notes = json['notes']?.toString();
    source = json['source']?.toString();
    sourceRef = json['source_ref']?.toString();
    invoiceId = json['invoice_id']?.toString();

    if (json['items'] != null && json['items'] is List) {
      items = List<dynamic>.from(json['items']);
    }

    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['number'] = number;
    data['customer_id'] = customerId;
    data['customer_name_snapshot'] = customerNameSnapshot;
    data['order_date'] = orderDate;
    data['expected_delivery_date'] = expectedDeliveryDate;
    data['status'] = status;
    data['taxable'] = taxable;
    data['total'] = total;
    data['notes'] = notes;
    data['source'] = source;
    data['source_ref'] = sourceRef;
    data['invoice_id'] = invoiceId;

    if (items != null) {
      data['items'] = items;
    }

    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;

    return data;
  }
}