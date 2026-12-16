/// Path navigasi aplikasi (kode layar mengacu ke DESIGN_BRIEF bagian 8).
class AppRoutes {
  const AppRoutes._();

  static const String login = '/login'; // S01

  static const String home = '/'; // S02
  static const String trucks = '/trucks'; // S03
  static const String truckNew = '/trucks/new'; // S04
  static String truckEdit(String truckId) => '/trucks/$truckId/edit'; // S04

  static const String check = '/check'; // S05
  static const String checkResult = '/check/result'; // S06
  static const String checkSplit = '/check/split'; // S07

  static String deliveryNote(String tripId) => '/notes/$tripId'; // S08
  static const String scan = '/scan'; // S09

  static const String history = '/history'; // S10
  static String historyDetail(String tripId) => '/history/$tripId';
  static const String profile = '/profile'; // S11
}
