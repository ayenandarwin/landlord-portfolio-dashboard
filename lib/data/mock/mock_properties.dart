import '../../models/enums.dart';
import '../../models/property.dart';
import '../../models/tenant.dart';

List<Property> buildMockProperties() {
  return [
    Property(
      id: 'p1',
      name: 'Maple Court Apartment 3B',
      address: '221 Maple Court, Yangon',
      imageUrl: 'https://picsum.photos/seed/p1/400/300',
      status: PropertyStatus.leased,
      monthlyRent: 850,
      tenant: const Tenant(
        name: 'Aung Kyaw',
        phone: '+95 9 123 456 78',
        email: 'aung.kyaw@example.com',
      ),
      leaseEndDate: DateTime(2026, 12, 31),
      paymentStatus: PaymentStatus.paid,
    ),
    Property(
      id: 'p2',
      name: 'Riverside Townhouse 12',
      address: '12 Riverside Rd, Mandalay',
      imageUrl: 'https://picsum.photos/seed/p2/400/300',
      status: PropertyStatus.leased,
      monthlyRent: 1200,
      tenant: const Tenant(
        name: 'Su Su Hlaing',
        phone: '+95 9 234 567 89',
        email: 'susu.hlaing@example.com',
      ),
      leaseEndDate: DateTime(2026, 9, 15),
      paymentStatus: PaymentStatus.overdue,
    ),
    Property(
      id: 'p3',
      name: 'Golden Hill Studio 5A',
      address: '5 Golden Hill St, Yangon',
      imageUrl: 'https://picsum.photos/seed/p3/400/300',
      status: PropertyStatus.available,
      monthlyRent: 600,
      applicantCount: 4,
      daysOnMarket: 12,
    ),
    Property(
      id: 'p4',
      name: 'Lakeview Condo 8F',
      address: '8 Lakeview Ave, Yangon',
      imageUrl: 'https://picsum.photos/seed/p4/400/300',
      status: PropertyStatus.maintenance,
      monthlyRent: 950,
    ),
    Property(
      id: 'p5',
      name: 'Sunrise Villa',
      address: '45 Sunrise Rd, Naypyidaw',
      imageUrl: 'https://picsum.photos/seed/p5/400/300',
      status: PropertyStatus.leased,
      monthlyRent: 1500,
      tenant: const Tenant(
        name: 'Min Thu',
        phone: '+95 9 345 678 90',
        email: 'min.thu@example.com',
      ),
      leaseEndDate: DateTime(2027, 3, 1),
      paymentStatus: PaymentStatus.paid,
    ),
    Property(
      id: 'p6',
      name: 'Downtown Loft 2C',
      address: '2 Downtown Sq, Yangon',
      imageUrl: 'https://picsum.photos/seed/p6/400/300',
      status: PropertyStatus.available,
      monthlyRent: 700,
      applicantCount: 1,
      daysOnMarket: 30,
    ),
    Property(
      id: 'p7',
      name: 'Garden Residence 4D',
      address: '4 Garden Rd, Bago',
      imageUrl: 'https://picsum.photos/seed/p7/400/300',
      status: PropertyStatus.available,
      monthlyRent: 550,
      applicantCount: 0,
      daysOnMarket: 45,
    ),
    Property(
      id: 'p8',
      name: 'Hillside Duplex 1A',
      address: '1 Hillside Ln, Mandalay',
      imageUrl: 'https://picsum.photos/seed/p8/400/300',
      status: PropertyStatus.maintenance,
      monthlyRent: 1100,
    ),
  ];
}
