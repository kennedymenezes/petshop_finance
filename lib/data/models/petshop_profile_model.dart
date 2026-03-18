class PetshopProfileModel {
  final int id;
  final String name;
  final String cnpj;
  final String address;
  final String phone;
  final String currency;
  final int fiscalDay;
  final bool notificationsEnabled;
  final bool darkTheme;

  PetshopProfileModel({
    this.id = 1,
    required this.name,
    this.cnpj = '',
    this.address = '',
    this.phone = '',
    this.currency = 'BRL',
    this.fiscalDay = 1,
    this.notificationsEnabled = true,
    this.darkTheme = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'cnpj': cnpj,
      'address': address,
      'phone': phone,
      'currency': currency,
      'fiscal_day': fiscalDay,
      'notifications_enabled': notificationsEnabled ? 1 : 0,
      'dark_theme': darkTheme ? 1 : 0,
    };
  }

  factory PetshopProfileModel.fromMap(Map<String, dynamic> map) {
    return PetshopProfileModel(
      id: map['id'] as int,
      name: map['name'] as String,
      cnpj: map['cnpj'] as String? ?? '',
      address: map['address'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      currency: map['currency'] as String? ?? 'BRL',
      fiscalDay: map['fiscal_day'] as int? ?? 1,
      notificationsEnabled: (map['notifications_enabled'] as int? ?? 1) == 1,
      darkTheme: (map['dark_theme'] as int? ?? 0) == 1,
    );
  }

  PetshopProfileModel copyWith({
    String? name,
    String? cnpj,
    String? address,
    String? phone,
    String? currency,
    int? fiscalDay,
    bool? notificationsEnabled,
    bool? darkTheme,
  }) {
    return PetshopProfileModel(
      id: id,
      name: name ?? this.name,
      cnpj: cnpj ?? this.cnpj,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      currency: currency ?? this.currency,
      fiscalDay: fiscalDay ?? this.fiscalDay,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkTheme: darkTheme ?? this.darkTheme,
    );
  }
}
