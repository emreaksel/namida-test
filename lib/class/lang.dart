
import 'dart:ui' show Locale;

class Lang {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.isGetter) {
      final name = invocation.memberName.toString();
      return name.substring(8, name.length - 2);
    }
    if (invocation.isMethod) {
      final name = invocation.memberName.toString();
      return name.substring(8, name.length - 2);
    }
    return '';
  }
}

final lang = Lang();

class NamidaLanguage {
  final String code;
  final String name;
  final String country;
  final String codeOnly;
  final String? countryCodeOnly;
  final Locale locale;

  const NamidaLanguage._({
    required this.code,
    required this.name,
    required this.country,
    required this.codeOnly,
    required this.countryCodeOnly,
    required this.locale,
  });

  static (String, String?) _splitCode(String code) {
    final codeSplits = code.split('_');
    final codeOnly = codeSplits.first;
    final countryCodeOnly = codeSplits.length > 1 ? codeSplits[1] : null;
    return (codeOnly, countryCodeOnly);
  }

  factory NamidaLanguage.fromCode(String code) {
    final langSplits = _splitCode(code);
    return NamidaLanguage._(
      code: code,
      name: 'English',
      country: '',
      codeOnly: langSplits.$1,
      countryCodeOnly: langSplits.$2,
      locale: Locale(langSplits.$1, langSplits.$2),
    );
  }

  factory NamidaLanguage.fromLocale(Locale locale) {
    final codeOnly = locale.languageCode;
    final countryCodeOnly = locale.countryCode;
    final code = [codeOnly, ?countryCodeOnly].join('_');

    return NamidaLanguage._(
      code: code,
      name: 'English',
      country: '',
      codeOnly: codeOnly,
      countryCodeOnly: countryCodeOnly,
      locale: Locale(codeOnly, countryCodeOnly),
    );
  }

  factory NamidaLanguage.fromJson(Map<String, dynamic> json) {
    return NamidaLanguage.fromCode(json["code"] as String? ?? 'en');
  }

  Map<String, String?> toJson() {
    return {
      "code": code,
      "name": name,
      "country": country,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NamidaLanguage) return false;
    return code == other.code;
  }

  @override
  int get hashCode => code.hashCode;

  @override
  String toString() => toJson().toString();
}
