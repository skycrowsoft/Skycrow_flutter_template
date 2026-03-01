import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';

import '../../enums/location_failure_enum.dart';

/*
class LocationService {
  static Future<Position> getCurrentLocation(BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      showCustomSnackBar(
        context,
        message: LocalizationKeys.locationServicesAreDisabled,
      );

      // throw Exception();
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        showCustomSnackBar(
          context,
          message: LocalizationKeys.locationPermissionsAreDenied,
        );
        //throw Exception(LocalizationKeys);
      }
    }

    if (permission == LocationPermission.deniedForever) {
      showCustomSnackBar(
        context,
        message: LocalizationKeys.locationPermissionsArePermanentlyDenied,
      );
      // throw Exception(LocalizationKeys.locationPermissionsArePermanentlyDenied);
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
*/
class LocationService {
  static Future<Either<LocationFailure, Position>> getCurrentLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Left(LocationFailure.serviceDisabled);
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Left(LocationFailure.permissionDenied);
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Left(LocationFailure.permissionDeniedForever);
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    return Right(position);
  }
}
