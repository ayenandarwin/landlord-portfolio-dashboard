import 'enums.dart';
import 'tenant.dart';

class Property {
  final String id;
  final String name;
  final String address;
  final String imageUrl;
  final PropertyStatus status;
  final double monthlyRent;

  // Populated when status == leased
  final Tenant? tenant;
  final DateTime? leaseEndDate;
  final PaymentStatus? paymentStatus;

  // Populated when status == available
  final int? applicantCount;
  final int? daysOnMarket;

  const Property({
    required this.id,
    required this.name,
    required this.address,
    required this.imageUrl,
    required this.status,
    required this.monthlyRent,
    this.tenant,
    this.leaseEndDate,
    this.paymentStatus,
    this.applicantCount,
    this.daysOnMarket,
  });

  Property copyWith({
    PropertyStatus? status,
    Tenant? tenant,
    DateTime? leaseEndDate,
    PaymentStatus? paymentStatus,
    int? applicantCount,
    int? daysOnMarket,
    bool clearOccupancyFields = false,
    bool clearAvailabilityFields = false,
  }) {
    return Property(
      id: id,
      name: name,
      address: address,
      imageUrl: imageUrl,
      status: status ?? this.status,
      monthlyRent: monthlyRent,
      tenant: clearOccupancyFields ? null : (tenant ?? this.tenant),
      leaseEndDate:
          clearOccupancyFields ? null : (leaseEndDate ?? this.leaseEndDate),
      paymentStatus:
          clearOccupancyFields ? null : (paymentStatus ?? this.paymentStatus),
      applicantCount: clearAvailabilityFields
          ? null
          : (applicantCount ?? this.applicantCount),
      daysOnMarket:
          clearAvailabilityFields ? null : (daysOnMarket ?? this.daysOnMarket),
    );
  }
}
