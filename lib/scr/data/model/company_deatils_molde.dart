class GetCompanyDeatilsMolde {
  bool? success;
  int? status;
  String? message;
  Data? data;
  String? timestamp;

  GetCompanyDeatilsMolde({
    this.success,
    this.status,
    this.message,
    this.data,
    this.timestamp,
  });

  GetCompanyDeatilsMolde.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    message = json['message'];

    data = json['data'] != null ? Data.fromJson(json['data']) : null;

    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['success'] = success;
    data['status'] = status;
    data['message'] = message;

    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }

    data['timestamp'] = timestamp;

    return data;
  }
}

class Data {
  String? id;
  String? companyName;
  String? legalName;
  String? proprietorName;
  String? businessConstitution;
  String? companyPhone;
  String? companyEmail;
  String? companyAddress;
  String? city;
  String? state;

  // FIXED
  String? stateCode;

  String? pinCode;
  String? website;
  String? gstin;
  String? pan;

  bool? gstRegistered;
  bool? msmeRegistered;

  // FIXED
  String? msmeNumber;

  String? bankName;
  String? bankBranch;
  String? bankAccountHolder;
  String? bankAccountNumber;
  String? bankIfsc;
  String? upiId;

  // FIXED
  String? upiQrUrl;

  bool? printBankDetails;

  // FIXED
  String? paymentLink;

  // FIXED
  String? logoUrl;

  String? letterheadUrl;

  // FIXED
  String? signatureUrl;

  String? authorisedSignatoryName;
  String? authorisedSignatoryDesignation;

  // FIXED
  String? fromEmail;

  // FIXED
  String? fromName;

  String? createdAt;
  String? updatedAt;

  Data({
    this.id,
    this.companyName,
    this.legalName,
    this.proprietorName,
    this.businessConstitution,
    this.companyPhone,
    this.companyEmail,
    this.companyAddress,
    this.city,
    this.state,
    this.stateCode,
    this.pinCode,
    this.website,
    this.gstin,
    this.pan,
    this.gstRegistered,
    this.msmeRegistered,
    this.msmeNumber,
    this.bankName,
    this.bankBranch,
    this.bankAccountHolder,
    this.bankAccountNumber,
    this.bankIfsc,
    this.upiId,
    this.upiQrUrl,
    this.printBankDetails,
    this.paymentLink,
    this.logoUrl,
    this.letterheadUrl,
    this.signatureUrl,
    this.authorisedSignatoryName,
    this.authorisedSignatoryDesignation,
    this.fromEmail,
    this.fromName,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    companyName = json['company_name']?.toString();
    legalName = json['legal_name']?.toString();
    proprietorName = json['proprietor_name']?.toString();
    businessConstitution = json['business_constitution']?.toString();
    companyPhone = json['company_phone']?.toString();
    companyEmail = json['company_email']?.toString();
    companyAddress = json['company_address']?.toString();
    city = json['city']?.toString();
    state = json['state']?.toString();

    // FIXED
    stateCode = json['state_code']?.toString();

    pinCode = json['pin_code']?.toString();
    website = json['website']?.toString();
    gstin = json['gstin']?.toString();
    pan = json['pan']?.toString();

    gstRegistered = json['gst_registered'];
    msmeRegistered = json['msme_registered'];

    // FIXED
    msmeNumber = json['msme_number']?.toString();

    bankName = json['bank_name']?.toString();
    bankBranch = json['bank_branch']?.toString();
    bankAccountHolder = json['bank_account_holder']?.toString();
    bankAccountNumber = json['bank_account_number']?.toString();
    bankIfsc = json['bank_ifsc']?.toString();
    upiId = json['upi_id']?.toString();

    // FIXED
    upiQrUrl = json['upi_qr_url']?.toString();

    printBankDetails = json['print_bank_details'];

    // FIXED
    paymentLink = json['payment_link']?.toString();

    // FIXED
    logoUrl = json['logo_url']?.toString();

    letterheadUrl = json['letterhead_url']?.toString();

    // FIXED
    signatureUrl = json['signature_url']?.toString();

    authorisedSignatoryName = json['authorised_signatory_name']?.toString();

    authorisedSignatoryDesignation = json['authorised_signatory_designation']
        ?.toString();

    // FIXED
    fromEmail = json['from_email']?.toString();

    // FIXED
    fromName = json['from_name']?.toString();

    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['company_name'] = companyName;
    data['legal_name'] = legalName;
    data['proprietor_name'] = proprietorName;
    data['business_constitution'] = businessConstitution;
    data['company_phone'] = companyPhone;
    data['company_email'] = companyEmail;
    data['company_address'] = companyAddress;
    data['city'] = city;
    data['state'] = state;
    data['state_code'] = stateCode;
    data['pin_code'] = pinCode;
    data['website'] = website;
    data['gstin'] = gstin;
    data['pan'] = pan;
    data['gst_registered'] = gstRegistered;
    data['msme_registered'] = msmeRegistered;
    data['msme_number'] = msmeNumber;
    data['bank_name'] = bankName;
    data['bank_branch'] = bankBranch;
    data['bank_account_holder'] = bankAccountHolder;
    data['bank_account_number'] = bankAccountNumber;
    data['bank_ifsc'] = bankIfsc;
    data['upi_id'] = upiId;
    data['upi_qr_url'] = upiQrUrl;
    data['print_bank_details'] = printBankDetails;
    data['payment_link'] = paymentLink;
    data['logo_url'] = logoUrl;
    data['letterhead_url'] = letterheadUrl;
    data['signature_url'] = signatureUrl;
    data['authorised_signatory_name'] = authorisedSignatoryName;
    data['authorised_signatory_designation'] = authorisedSignatoryDesignation;
    data['from_email'] = fromEmail;
    data['from_name'] = fromName;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;

    return data;
  }
}
