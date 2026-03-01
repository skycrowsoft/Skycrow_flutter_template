
import '../managers/BuildType/build_type.dart';

class ApiKeys {
  /// KEYs
  static const grantTypeRefreshToken = "refresh_token";
  static const authorization = "Authorization";
  static const devToken = "devtoken";
  static const guestToken = "guest_token";
  static const accept = "Accept";
  static const applicationJson = "application/json";
  static const locale = "Accept-Language";
  static const contentType = "Content-Type";
  static const keyBearer = "Bearer";
  static const keyType = "device-type";

  /// URLs
  static const baseDevUrl = "https://{dev url}/api/v1";
  static const baseProductionUrl =
      "https://{dev url}/api/v1";

  static final currentEnvironment = isDevMode()
      ? baseDevUrl
      : baseProductionUrl;

  //static const apiKeyUrl = "https://serverdoc.material-stations.com/api/v1";
  //static const baseApiUrl = '/$apiKeyUrl';
  static final login = '$currentEnvironment/login';
  static final register = '$currentEnvironment/register';
  static final profile = '$currentEnvironment/profile';

}
