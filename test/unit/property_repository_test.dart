import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/data/repositories/property_repository.dart';
import 'package:landlord_portfolio/models/enums.dart';

void main() {
  group('PropertyRepository', () {
    test('fetchProperties returns the seeded mock dataset', () async {
      final repo = PropertyRepository();

      final properties = await repo.fetchProperties();

      expect(properties.length, 8);
      expect(properties.map((p) => p.id), contains('p1'));
    });

    test('updateStatus changes status and clears occupancy fields when leaving leased',
        () async {
      final repo = PropertyRepository();

      final updated = await repo.updateStatus('p1', PropertyStatus.available);

      expect(updated.status, PropertyStatus.available);
      expect(updated.tenant, isNull);
      expect(updated.leaseEndDate, isNull);
      expect(updated.paymentStatus, isNull);
      expect(updated.applicantCount, isNotNull);
      expect(updated.daysOnMarket, isNotNull);
    });

    test('updateStatus clears availability fields when leaving available',
        () async {
      final repo = PropertyRepository();

      final updated = await repo.updateStatus('p3', PropertyStatus.leased);

      expect(updated.status, PropertyStatus.leased);
      expect(updated.applicantCount, isNull);
      expect(updated.daysOnMarket, isNull);
    });

    test('updateStatus persists the change for subsequent fetches', () async {
      final repo = PropertyRepository();

      await repo.updateStatus('p4', PropertyStatus.leased);
      final properties = await repo.fetchProperties();

      final p4 = properties.firstWhere((p) => p.id == 'p4');
      expect(p4.status, PropertyStatus.leased);
    });

    test('updateStatus throws for an unknown property id', () async {
      final repo = PropertyRepository();

      expect(
        () => repo.updateStatus('does-not-exist', PropertyStatus.leased),
        throwsArgumentError,
      );
    });

    test('resetToDefaults discards mutations made via updateStatus', () async {
      final repo = PropertyRepository();

      await repo.updateStatus('p1', PropertyStatus.maintenance);
      final reset = await repo.resetToDefaults();

      final p1 = reset.firstWhere((p) => p.id == 'p1');
      expect(p1.status, PropertyStatus.leased);
    });
  });
}
