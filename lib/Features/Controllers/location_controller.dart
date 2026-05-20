// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class LocationController extends GetxController {
//   var predictions = [].obs;
//
//   final String apiKey = "AIzaSyC2JgccRMqweChAxeShHiLLaFnVLrPBe_I";
//
//   Future getSuggestions(String input) async {
//     if (input.isEmpty) {
//       predictions.clear();
//       return;
//     }
//
//     final url =
//         "https://maps.googleapis.com/maps/api/place/autocomplete/json"
//         "?input=$input&key=$apiKey&components=country:pk";
//
//     final response = await http.get(Uri.parse(url));
//
//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       predictions.value = data['predictions'] ?? [];
//     }
//   }
// }


import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LocationController extends GetxController {
  var predictions = [].obs;

  final String apiKey = "AIzaSyC2JgccRMqweChAxeShHiLLaFnVLrPBe_I";

  Future getSuggestions(String input) async {
    if (input.isEmpty) {
      predictions.clear();
      return;
    }

    final url =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json"
        "?input=$input&key=$apiKey&components=country:pk";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      predictions.value = data['predictions'] ?? [];
    }
  }
}