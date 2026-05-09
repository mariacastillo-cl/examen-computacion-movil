class ProviderModel {
  final int id;
  final String name;
  final String lastName;
  final String mail;
  final String state;

  ProviderModel({
    required this.id,
    required this.name,
    required this.lastName,
    required this.mail,
    required this.state,
  });

  String get fullName => '$name $lastName'.trim();

  factory ProviderModel.fromJson(Map<String, dynamic> json) {
    return ProviderModel(
      id: _parseInt(json['provider_id']),
      name: (json['provider_name'] ?? '').toString(),
      lastName: (json['provider_last_name'] ?? '').toString(),
      mail: (json['provider_mail'] ?? '').toString(),
      state: (json['provider_state'] ?? 'Activo').toString(),
    );
  }

  Map<String, dynamic> toCreateJson() => {
        'provider_name': name,
        'provider_last_name': lastName,
        'provider_mail': mail,
        'provider_state': state,
      };

  Map<String, dynamic> toUpdateJson() => {
        'provider_id': id,
        'provider_name': name,
        'provider_last_name': lastName,
        'provider_mail': mail,
        'provider_state': state,
      };

  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}
