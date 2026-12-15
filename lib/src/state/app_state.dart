import 'package:flutter/material.dart';
import '../models/app_models.dart';

class GimBooksState extends ChangeNotifier {
  BusinessProfile _business = const BusinessProfile();

  final List<Party> _parties = [
    const Party(
      id: 'p1',
      name: 'Cash Sale',
      address: '',
      isFavourite: true,
    ),
    const Party(
      id: 'p2',
      name: 'DEMO GST Register Party',
      gstNumber: '22AAAAA0000A1Z5',
      address:
          'Second Floor 106/3 Avanti Vihar Road Raipur Raipur Chhattisgarh 492004, Raipur, Chhattisgarh, 492004, India',
      gstTreatment: 'REGISTERED_REGULAR',
    ),
  ];

  final List<InvoiceRecord> _invoices = [];
  final List<QuotationRecord> _quotations = [];
  final List<PurchaseBill> _purchases = [];

  BusinessProfile get business => _business;
  List<Party> get parties => List.unmodifiable(_parties);
  List<InvoiceRecord> get invoices => List.unmodifiable(_invoices);
  List<QuotationRecord> get quotations => List.unmodifiable(_quotations);
  List<PurchaseBill> get purchases => List.unmodifiable(_purchases);

  int get nextInvoiceNumber => _invoices.length + 1;
  int get nextQuotationNumber => _quotations.length + 1;
  int get nextPurchaseNumber => _purchases.length + 1;

  void updateBusiness(BusinessProfile updated) {
    _business = updated;
    notifyListeners();
  }

  void addParty(Party party) {
    _parties.insert(0, party);
    notifyListeners();
  }

  void togglePartyFavourite(String id) {
    final idx = _parties.indexWhere((p) => p.id == id);
    if (idx != -1) {
      _parties[idx] = _parties[idx].copyWith(
        isFavourite: !_parties[idx].isFavourite,
      );
      notifyListeners();
    }
  }

  void addInvoice(InvoiceRecord invoice) {
    _invoices.insert(0, invoice);
    notifyListeners();
  }

  void addQuotation(QuotationRecord quotation) {
    _quotations.insert(0, quotation);
    notifyListeners();
  }

  void addPurchase(PurchaseBill bill) {
    _purchases.insert(0, bill);
    notifyListeners();
  }
}

class GimBooksScope extends InheritedNotifier<GimBooksState> {
  const GimBooksScope({
    super.key,
    required GimBooksState state,
    required super.child,
  }) : super(notifier: state);

  static GimBooksState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<GimBooksScope>();
    assert(scope != null, 'GimBooksScope not found in widget tree');
    return scope!.notifier!;
  }
}

String formatDisplayDate(DateTime date) {
  final d = date.day.toString().padLeft(2, '0');
  final m = date.month.toString().padLeft(2, '0');
  final y = date.year.toString();
  return '$d-$m-$y';
}

String formatCurrency(double value) {
  return '₹ ${value.toStringAsFixed(2)}';
}
