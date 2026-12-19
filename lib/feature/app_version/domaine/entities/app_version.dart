import 'package:equatable/equatable.dart';

/// Numéro de version `majeur.mineur.révision`, comparé segment par segment.
class AppVersion extends Equatable implements Comparable<AppVersion> {
  /// Analyse [value] ; lève [FormatException] si le format est invalide.
  factory AppVersion.parse(String value) {
    final cleaned = value.trim();
    final body = cleaned.startsWith('v') || cleaned.startsWith('V')
        ? cleaned.substring(1)
        : cleaned;
    final segments = body.split('.');
    if (segments.length != 3) {
      throw FormatException('Version invalide : $value');
    }

    final numbers = <int>[];
    for (final segment in segments) {
      if (segment.isEmpty || !_digits.hasMatch(segment)) {
        throw FormatException('Version invalide : $value');
      }
      numbers.add(int.parse(segment));
    }
    return AppVersion(numbers[0], numbers[1], numbers[2]);
  }

  /// Analyse [value] ; retourne `null` si le format est invalide.
  static AppVersion? tryParse(String? value) {
    if (value == null) return null;
    try {
      return AppVersion.parse(value);
    } on FormatException {
      return null;
    }
  }

  const AppVersion(this.major, this.minor, this.patch);

  static final _digits = RegExp(r'^\d+$');

  final int major;
  final int minor;
  final int patch;

  @override
  List<Object> get props => [major, minor, patch];

  @override
  int compareTo(AppVersion other) {
    if (major != other.major) return major.compareTo(other.major);
    if (minor != other.minor) return minor.compareTo(other.minor);
    return patch.compareTo(other.patch);
  }

  bool operator <(AppVersion other) => compareTo(other) < 0;

  bool operator >(AppVersion other) => compareTo(other) > 0;

  bool operator <=(AppVersion other) => compareTo(other) <= 0;

  bool operator >=(AppVersion other) => compareTo(other) >= 0;

  @override
  String toString() => '$major.$minor.$patch';
}
