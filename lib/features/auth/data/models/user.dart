
class UserLocal {
  final String id;
  final String name;
  final String email;
  final String apiToken;
  final String phone;
  final String about;
  final String image;
  final String password;
 // final List<Address> address;
  final String selectedAddress;
  final double latitude;
  final double longitude;
  final String recommendation;
  final bool firstLoad;

  final int popupLocker;
  final List favoriteShop;
  final String walletAmount;
  final String loginVia;
  final String zoneId;
  final String description;
  final String locationType;
  final String filterId;
  final String tokenNotification;

  final bool auth;

  //  String role;

  const UserLocal({
    this.id = '',
    this.name = '',
    this.email = '',
    this.apiToken = '',
    this.phone = '',
    this.about = '',
    this.image = '',
    this.password = '',
   // this.address = const [],
    this.selectedAddress = '',
    this.latitude = 0,
    this.longitude = 0,
    this.recommendation = '',
    this.firstLoad = false,
    this.popupLocker = 0,
    this.favoriteShop = const [],
    this.walletAmount = '',
    this.loginVia = '',
    this.zoneId = '',
    this.description = '',
    this.locationType = '',
    this.filterId = '',
    this.tokenNotification = '',
    this.auth = false,
  });

  factory UserLocal.fromJson(Map<String, dynamic> jsonMap) {
    return UserLocal(
      id: jsonMap['id'].toString(),
      name: jsonMap['name'] ?? '',
      email: jsonMap['email'] ?? '',
      phone: jsonMap['phone'] ?? "",
      auth: jsonMap['auth'] ?? false,
      apiToken: jsonMap['api_token'] ?? '',
      selectedAddress: jsonMap['selected_address'] ?? "",
    /*  address: jsonMap['address'] != null
          ? List.from(
              jsonMap['address'],
            ).map((element) => Address.fromJSON(element)).toList()
          : [],*/

      image: jsonMap['image'] ?? 'noimg',
      recommendation: jsonMap['recommendation'],
      latitude: jsonMap['latitude'] != null
          ? double.parse(jsonMap['latitude'])
          : 0.0,
      longitude: jsonMap['longitude'] != null
          ? double.parse(jsonMap['longitude'])
          : 0.0,
      favoriteShop: jsonMap['favoriteShop'],
      walletAmount: jsonMap['walletAmount'] ?? '0',
      loginVia: jsonMap['loginVia'],
      zoneId: jsonMap['zoneId'],
      tokenNotification: jsonMap['tokenNotification'] ?? '',
      description: jsonMap['description'] ?? '',
    );
  }

  Map toMap() => {
    "id": id,
    "email": email,
    "name": name,
    "image": image,
    "locationType": locationType,
    "api_token": apiToken,
    "favoriteShop": favoriteShop,
    "selected_address": selectedAddress,
   // "address": address,
    "phone": phone,
    "auth": auth,
    "latitude": latitude,
    "longitude": longitude,
    "recommendation": recommendation,
    "walletAmount": walletAmount,
    "firstLoad": firstLoad,
    "loginVia": loginVia,
    "filterId": filterId,
    "tokenNotification": tokenNotification,
  };



}
