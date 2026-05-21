import 'package:get/get.dart';

import '../services/api_service.dart';

class CharacterController extends GetxController {
  var characters = [].obs;

  @override
  void onInit() {
    fetchCharacters();
    super.onInit();
  }

  void fetchCharacters() async {
    final data = await ApiService.getCharacters();

    characters.value = data;
  }
}