import 'dart:developer';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../../core/enums/general.dart';
import '../../../../../core/managers/preferences/preferences_manager.dart';
import '../../../../../core/utils/location/location_service.dart';
import 'location_state.dart';

class LocationCubit extends Cubit<LocationState> {
  LocationCubit() : super(const LocationState());

  static LocationCubit get(context) => BlocProvider.of(context);

  Future<Position?> getCurrentLocation() async {
    emit(state.copyWith(flowStateApp: FlowStateApp.loading));

    final result = await LocationService.getCurrentLocation();

    if (isClosed) return null;
    Position? fetchedPosition;

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            flowStateApp: FlowStateApp.error,
            locationFailure: failure,
          ),
        );
        fetchedPosition = null;
      },
      (position) async {
        await PreferencesManager().setLocation(
          LocationModel(lat: position.latitude, lng: position.longitude),
        );

        await _getAddressFromLatLng(position, true);
        emit(
          state.copyWith(
            flowStateApp: FlowStateApp.success,
            position: position,
          ),
        );
        fetchedPosition = position;
      },
    );
    return fetchedPosition;
  }

  Future<Position?> fetchPosition() async {
    final lat = await PreferencesManager().getLatitude();
    final lon = await PreferencesManager().getLongitude();

    if (lat != null && lon != null) {
      final cachedPosition = Position(
        latitude: lat,
        longitude: lon,
        timestamp: DateTime.now(),
        accuracy: 0,
        altitude: 0,
        altitudeAccuracy: 0,
        heading: 0,
        headingAccuracy: 0,
        speed: 0,
        speedAccuracy: 0,
      );
      await _getAddressFromLatLng(cachedPosition, false);
      emit(
        state.copyWith(
          position: cachedPosition,
          flowStateApp: FlowStateApp.success,
        ),
      );
      return cachedPosition;
    }

    return await getCurrentLocation();
  }

  _getAddressFromLatLng(Position currentPosition, bool isCurrent) async {
    if (Platform.isIOS || Platform.isAndroid) {
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          currentPosition.latitude,
          currentPosition.longitude,
        );

        Placemark place = placemarks[0];
        if (placemarks[0].locality != null &&
            (placemarks[0].locality?.isNotEmpty ?? false)) {
          log(
            "${place.street}, ${place.subLocality}, ${place.administrativeArea},${place.postalCode}, ${place.country}",
          );
          emit(
            isCurrent
                ? state.copyWith(
                    currentAddress:
                        "${place.street}, ${place.subLocality}, ${place.administrativeArea},${place.postalCode}, ${place.country}",
                  )
                : state.copyWith(
                    activeAddress:
                        "${place.street}, ${place.subLocality}, ${place.administrativeArea},${place.postalCode}, ${place.country}",
                  ),
          );
        } else {
          isCurrent
              ? emit(
                  state.copyWith(
                    currentAddress:
                        "${place.street}, ${place.subAdministrativeArea}, ${place.administrativeArea},${place.postalCode}, ${place.country}",
                  ),
                )
              : state.copyWith(
                  activeAddress:
                      "${place.street}, ${place.subAdministrativeArea}, ${place.administrativeArea},${place.postalCode}, ${place.country}",
                );
        }
      } catch (e) {
        log(e.toString());
      }
    }
  }

  Future<void> updateLocation(LocationModel location) async {
    emit(state.copyWith(flowStateApp: FlowStateApp.loading));
    await PreferencesManager().setLocation(location);
    final manualPosition = Position(
      latitude: location.lat,
      longitude: location.lng,
      timestamp: DateTime.now(),
      accuracy: 0,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    );

    emit(
      state.copyWith(
        flowStateApp: FlowStateApp.success,
        position: manualPosition,
        activeAddress: location.description ?? state.activeAddress,
      ),
    );
  }

/*  Future<void> setCurrentLocation(Position position) async {
    await PreferencesManager().setLocation(
      //position.latitude,
      //position.longitude,
    );

    emit(
      state.copyWith(flowStateApp: FlowStateApp.success, position: position),
    );
  }*/
}

class LocationModel {
  final double lat, lng;
  final String? description;

  LocationModel({required this.lat, required this.lng, this.description});
}
