class Address {
  final String id;
  final String addressSelect;
  final double latitude;
  final double longitude;
  final String isDefault;
  final String username;
  final String phone;
  final String userId;
  final bool selected;

  Address({
    this.id = '',
    this.addressSelect = '',
    this.latitude = 0,
    this.longitude = 0,
    this.isDefault = '',
    this.username = '',
    this.phone = '',
    this.userId = '',
    this.selected = false,
  });

  factory Address.fromJSON(Map<String, dynamic> jsonMap) {
    return Address(
      id: jsonMap['id'].toString(),
      addressSelect: jsonMap['addressSelect'] ?? '',
      latitude: jsonMap['latitude'] != null
          ? jsonMap['latitude'].toDouble()
          : 0.0,
      longitude: jsonMap['longitude'] != null
          ? jsonMap['longitude'].toDouble()
          : 0.0,
      isDefault: jsonMap['is_default'] != null ? jsonMap['isDefault'] : '',
      username: jsonMap['username'] ?? '',
      phone: jsonMap['phone'] ?? '',
      userId: jsonMap['userId'] ?? '',
      selected: jsonMap['selected'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "addressSelect": addressSelect,
    "latitude": latitude,
    "longitude": longitude,
    "isDefault": isDefault,
    "username": username,
    "phone": phone,
    "userId": userId,
  };

  Map toMap() => {
    "id": id,
    "addressSelect": addressSelect,
    "latitude": latitude,
    "longitude": longitude,
    "isDefault": isDefault,
    "username": username,
    "phone": phone,
    "userId": userId,
  };
}
