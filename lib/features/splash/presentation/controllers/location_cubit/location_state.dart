import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../../core/enums/general.dart';
import '../../../../../core/enums/location_failure_enum.dart';

class LocationState extends Equatable {
  final FlowStateApp flowStateApp;
  final Position? position;
  final LocationFailure? locationFailure;
  final String currentAddress;
  final String activeAddress;

  const LocationState({
    this.flowStateApp = FlowStateApp.initial,
    this.position,
    this.locationFailure,
    this.currentAddress = '',
    this.activeAddress = '',
  });

  LocationState copyWith({
    FlowStateApp? flowStateApp,
    Position? position,
    LocationFailure? locationFailure,
    String? currentAddress,
    String? activeAddress,
  }) {
    return LocationState(
      flowStateApp: flowStateApp ?? this.flowStateApp,
      position: position ?? this.position,
      locationFailure: locationFailure ?? this.locationFailure,
      currentAddress: currentAddress ?? this.currentAddress,
      activeAddress: activeAddress ?? this.activeAddress,
    );
  }

  @override
  List<Object?> get props => [
    flowStateApp,
    position,
    locationFailure,
    currentAddress,
    activeAddress,
  ];
}
