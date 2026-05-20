import 'package:mechalink/Constant/api_constant.dart';
import 'package:mechalink/Core/Services/api_services.dart';

class LocationRepository {
  final ApiService apiService;

  LocationRepository(this.apiService);

  Future getPlaces(String input) async {
    final url = ApiConstants.placeAutocomplete(input);
    return await apiService.getRequest(url);
  }
}