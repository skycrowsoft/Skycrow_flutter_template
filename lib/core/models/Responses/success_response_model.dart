// To parse this JSON data, do
//
//     final successResponseModel = successResponseModelFromJson(jsonString);

import 'dart:convert';

SuccessResponseModel successResponseModelFromJson(String str) => SuccessResponseModel.fromJson(json.decode(str));

String successResponseModelToJson(SuccessResponseModel data) => json.encode(data.toJson());

class SuccessResponseModel {
  String? status;
  String? message;
  String? uuid;
  String? roomsIDs;
  String? roomsNames;

  SuccessResponseModel({
    this.status,
    this.message,
    this.uuid,
    this.roomsIDs,
    this.roomsNames,
  });

  factory SuccessResponseModel.fromJson(Map<String, dynamic> json) => SuccessResponseModel(
    status: json["status"],
    message: json["message"],
    uuid: json["uuid"],
    roomsIDs: json["rooms_IDs"],
    roomsNames: json["rooms_Names"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "uuid": uuid,
    "rooms_IDs": roomsIDs,
    "rooms_Names": roomsNames,
  };
}
