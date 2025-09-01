

import 'Flavor/flavor_config.dart';
import 'main.dart' as poc;


Future<void> main() async {
  FlavorConfig.appFlavor = Flavor.sit;
  await poc.main();
}


