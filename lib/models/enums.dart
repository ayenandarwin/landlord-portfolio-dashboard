enum PropertyStatus { leased, available, maintenance }

extension PropertyStatusX on PropertyStatus {
  String get label {
    switch (this) {
      case PropertyStatus.leased:
        return 'Leased';
      case PropertyStatus.available:
        return 'Available';
      case PropertyStatus.maintenance:
        return 'Maintenance';
    }
  }
}

enum PaymentStatus { paid, overdue }

extension PaymentStatusX on PaymentStatus {
  String get label {
    switch (this) {
      case PaymentStatus.paid:
        return 'Paid';
      case PaymentStatus.overdue:
        return 'Overdue';
    }
  }
}
