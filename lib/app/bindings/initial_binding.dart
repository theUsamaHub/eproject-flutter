import 'package:get/get.dart';
import '../../core/data/mock_data_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MockDataService());
  }
}
