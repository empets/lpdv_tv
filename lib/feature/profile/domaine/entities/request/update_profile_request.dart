const _unset = _Unset();

class _Unset {
  const _Unset();
}

/// Requête `PATCH /profile`.
///
/// Chaque champ utilise un sentinelle pour distinguer :
/// - un champ omis (non envoyé dans le JSON),
/// - un champ défini (`String`),
/// - un champ explicitement effacé (`null`).
class UpdateProfileRequest {
  const UpdateProfileRequest({
    Object? name = _unset,
    Object? username = _unset,
    Object? bio = _unset,
    Object? avatarUrl = _unset,
    Object? coverUrl = _unset,
    Object? city = _unset,
    Object? country = _unset,
    Object? phone = _unset,
    Object? phone2 = _unset,
    Object? birthDate = _unset,
    Object? address = _unset,
    Object? nationality = _unset,
    Object? churchId = _unset,
    Object? conversionDate = _unset,
  }) : _name = name,
       _username = username,
       _bio = bio,
       _avatarUrl = avatarUrl,
       _coverUrl = coverUrl,
       _city = city,
       _country = country,
       _phone = phone,
       _phone2 = phone2,
       _birthDate = birthDate,
       _address = address,
       _nationality = nationality,
       _churchId = churchId,
       _conversionDate = conversionDate;

  /// Construit une requête depuis un ensemble de champs modifiés.
  ///
  /// Une clé absente est omise du PATCH ; une clé présente avec `null` efface
  /// le champ correspondant.
  factory UpdateProfileRequest.fromChanges(Map<String, String?> changes) {
    return UpdateProfileRequest(
      name: changes.containsKey('name') ? changes['name'] : _unset,
      username: changes.containsKey('username') ? changes['username'] : _unset,
      bio: changes.containsKey('bio') ? changes['bio'] : _unset,
      avatarUrl: changes.containsKey('avatarUrl')
          ? changes['avatarUrl']
          : _unset,
      coverUrl: changes.containsKey('coverUrl') ? changes['coverUrl'] : _unset,
      city: changes.containsKey('city') ? changes['city'] : _unset,
      country: changes.containsKey('country') ? changes['country'] : _unset,
      phone: changes.containsKey('phone') ? changes['phone'] : _unset,
      phone2: changes.containsKey('phone2') ? changes['phone2'] : _unset,
      birthDate: changes.containsKey('birthDate')
          ? changes['birthDate']
          : _unset,
      address: changes.containsKey('address') ? changes['address'] : _unset,
      nationality: changes.containsKey('nationality')
          ? changes['nationality']
          : _unset,
      churchId: changes.containsKey('churchId') ? changes['churchId'] : _unset,
      conversionDate: changes.containsKey('conversionDate')
          ? changes['conversionDate']
          : _unset,
    );
  }

  final Object? _name;
  final Object? _username;
  final Object? _bio;
  final Object? _avatarUrl;
  final Object? _coverUrl;
  final Object? _city;
  final Object? _country;
  final Object? _phone;
  final Object? _phone2;
  final Object? _birthDate;
  final Object? _address;
  final Object? _nationality;
  final Object? _churchId;
  final Object? _conversionDate;

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};

    void add(String key, Object? value) {
      if (!identical(value, _unset)) {
        json[key] = value as String?;
      }
    }

    add('name', _name);
    add('username', _username);
    add('bio', _bio);
    add('avatarUrl', _avatarUrl);
    add('coverUrl', _coverUrl);
    add('city', _city);
    add('country', _country);
    add('phone', _phone);
    add('phone2', _phone2);
    add('birthDate', _birthDate);
    add('address', _address);
    add('nationality', _nationality);
    add('churchId', _churchId);
    add('conversionDate', _conversionDate);

    return json;
  }
}
