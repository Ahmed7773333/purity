class InfoResponse {
  final List<InfoItem> infoList;

  InfoResponse({this.infoList = const []});

  factory InfoResponse.fromJson(Map<String, dynamic> json) {
    return InfoResponse(
      infoList:
          (json['info'] as List?)?.map((i) => InfoItem.fromJson(i)).toList() ??
              [],
    );
  }

  String? get videoLink => infoList
      .firstWhere((i) => i.name == 'video_link',
          orElse: () => InfoItem(id: 0, name: '', value: ''))
      .value;

  String? get videoDescription => infoList
      .firstWhere((i) => i.name == 'video_dis',
          orElse: () => InfoItem(id: 0, name: '', value: ''))
      .value;

  String? get videoTitle => infoList
      .firstWhere((i) => i.name == 'video_title',
          orElse: () => InfoItem(id: 0, name: '', value: ''))
      .value;
}

class InfoItem {
  final int id;
  final String name;
  final String value;

  InfoItem({required this.id, required this.name, required this.value});

  factory InfoItem.fromJson(Map<String, dynamic> json) {
    return InfoItem(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] ?? '',
      value: json['value']?.toString() ?? '',
    );
  }
}
