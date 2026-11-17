import 'dart:developer';

String get_url(
    {required Map<String, dynamic> map,
    required String token,
    required String? discipline_id}) {
  String? _url = map['baseUrl'];
  List<String> _queryies = List.from(map['queryies']).cast<String>();
  log(map.toString(), name: 'MAP');
  return '$_url${_queryies[0]}=$token&${_queryies[1]}=$discipline_id';
}
