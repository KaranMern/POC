

enum Flavor {
  sit,
  uat,
  prod,
}

class FlavorConfig {
  static Flavor? appFlavor;

  static String get title {
    switch (appFlavor) {
      case Flavor.sit:
        return 'POC SIT';
      case Flavor.uat:
        return 'POC UAT';
      case Flavor.prod:
        return 'POC';
      default:
        return 'POC';
    }
  }

  static bool get isDevelopment {
    switch (appFlavor) {
      case Flavor.sit:
        return false;
      case Flavor.uat:
        return false;
      case Flavor.prod:
        return true;
      default:
        return false;
    }
  }

}
 