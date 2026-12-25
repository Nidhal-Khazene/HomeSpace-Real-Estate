abstract class BackendBreakpoint {
  static const String kBaseUrl = 'https://api.rentcast.io/v1/';
  static const String kGetSaleListings = "listings/sale";

  static const String getAutocomplete =
      "https://places.googleapis.com/v1/places:autocomplete";
  static const String getPlaceDetails =
      "https://places.googleapis.com/v1/places";
  static const String getRoute =
      "https://routes.googleapis.com/directions/v2:computeRoutes";
}
