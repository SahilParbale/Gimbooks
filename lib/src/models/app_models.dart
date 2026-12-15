import 'package:flutter/material.dart';

class DashboardTileData {
  final String label;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final String? badgeText;
  final Color badgeColor;

  const DashboardTileData({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    this.badgeText,
    this.badgeColor = const Color(0xFFD9383A),
  });
}

class BusinessProfile {
  final String gstNumber;
  final String firmName;
  final String mobileNumber;
  final String address;
  final String city;
  final String state;
  final String pincode;
  final String panNumber;
  final String email;

  const BusinessProfile({
    this.gstNumber = '',
    this.firmName = 'My Company',
    this.mobileNumber = '+91 8459396714',
    this.address = '',
    this.city = '',
    this.state = '',
    this.pincode = '',
    this.panNumber = '',
    this.email = '',
  });

  bool get isRegistered => gstNumber.trim().isNotEmpty;

  BusinessProfile copyWith({
    String? gstNumber,
    String? firmName,
    String? mobileNumber,
    String? address,
    String? city,
    String? state,
    String? pincode,
    String? panNumber,
    String? email,
  }) {
    return BusinessProfile(
      gstNumber: gstNumber ?? this.gstNumber,
      firmName: firmName ?? this.firmName,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
      panNumber: panNumber ?? this.panNumber,
      email: email ?? this.email,
    );
  }
}

class Party {
  final String id;
  final String name;
  final String gstNumber;
  final String mobileNumber;
  final String address;
  final String partyType;
  final String gstTreatment;
  final String email;
  final double openingBalance;
  final bool isToReceive;
  final bool isFavourite;

  const Party({
    required this.id,
    required this.name,
    this.gstNumber = '',
    this.mobileNumber = '',
    this.address = '',
    this.partyType = 'Buyer',
    this.gstTreatment = 'CONSUMER',
    this.email = '',
    this.openingBalance = 0,
    this.isToReceive = true,
    this.isFavourite = false,
  });

  Party copyWith({bool? isFavourite}) {
    return Party(
      id: id,
      name: name,
      gstNumber: gstNumber,
      mobileNumber: mobileNumber,
      address: address,
      partyType: partyType,
      gstTreatment: gstTreatment,
      email: email,
      openingBalance: openingBalance,
      isToReceive: isToReceive,
      isFavourite: isFavourite ?? this.isFavourite,
    );
  }
}

class LineItem {
  final String name;
  final double quantity;
  final String unit;
  final double rate;
  final double gstPercent;

  const LineItem({
    required this.name,
    required this.quantity,
    this.unit = 'PCS',
    required this.rate,
    this.gstPercent = 0,
  });

  double get subtotal => quantity * rate;
  double get taxAmount => subtotal * (gstPercent / 100);
  double get total => subtotal + taxAmount;
}

class InvoiceRecord {
  final String prefix;
  final int number;
  final String type;
  final DateTime date;
  final DateTime? dueDate;
  final Party? buyer;
  final List<LineItem> items;

  const InvoiceRecord({
    required this.prefix,
    required this.number,
    required this.type,
    required this.date,
    this.dueDate,
    this.buyer,
    required this.items,
  });

  String get voucherCode => '$prefix$number';
  double get totalAmount => items.fold(0, (sum, item) => sum + item.total);
}

class QuotationRecord {
  final String prefix;
  final int number;
  final DateTime date;
  final DateTime validUntil;
  final Party? buyer;
  final List<LineItem> items;
  final String status;

  const QuotationRecord({
    this.prefix = 'QTN',
    required this.number,
    required this.date,
    required this.validUntil,
    this.buyer,
    required this.items,
    this.status = 'Pending',
  });

  String get code => '$prefix$number';
  double get totalAmount => items.fold(0, (sum, item) => sum + item.total);
}

class PurchaseBill {
  final String billNo;
  final DateTime date;
  final Party? seller;
  final double amount;

  const PurchaseBill({
    required this.billNo,
    required this.date,
    this.seller,
    required this.amount,
  });
}
