import '../../models/enums.dart';
import '../../models/property.dart';
import '../mock/mock_properties.dart';

/// In-memory mock repository. Simulates network latency for
/// pull-to-refresh and status update flows.
class PropertyRepository {
  List<Property> _properties = buildMockProperties();

  Future<List<Property>> fetchProperties() async {
    await Future.delayed(const Duration(milliseconds: 900));
    return List.unmodifiable(_properties);
  }

  Future<List<Property>> resetToDefaults() async {
    await Future.delayed(const Duration(milliseconds: 400));
    _properties = buildMockProperties();
    return List.unmodifiable(_properties);
  }

  Future<Property> updateStatus(String id, PropertyStatus newStatus) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _properties.indexWhere((p) => p.id == id);
    if (index == -1) {
      throw ArgumentError('Property not found: $id');
    }

    final current = _properties[index];
    final updated = current.copyWith(
      status: newStatus,
      clearOccupancyFields: newStatus != PropertyStatus.leased,
      clearAvailabilityFields: newStatus != PropertyStatus.available,
      applicantCount: newStatus == PropertyStatus.available
          ? (current.applicantCount ?? 0)
          : null,
      daysOnMarket:
          newStatus == PropertyStatus.available ? (current.daysOnMarket ?? 0) : null,
    );

    _properties[index] = updated;
    return updated;
  }
}
