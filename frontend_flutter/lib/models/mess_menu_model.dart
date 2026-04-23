class MessMenuModel {
  final Map<String, dynamic> menu;
  final String today;

  MessMenuModel({required this.menu, required this.today});

  factory MessMenuModel.fromJson(Map<String, dynamic> json) {
    return MessMenuModel(
      menu: json['menu'],
      today: json['today'],
    );
  }
}