class ApiConstants {
  static const String apiKey = "AIzaSyC2JgccRMqweChAxeShHiLLaFnVLrPBe_I";

  static String placeAutocomplete(String input) {
    return "https://maps.googleapis.com/maps/api/place/autocomplete/json"
        "?input=$input&key=$apiKey&components=country:pk";
  }
}