extension NumberSplitter on String {
  String get capitalize {
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  bool get isAlphanumeric {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);
  }

  num get toNum {
    final value = double.tryParse(this) ?? 0;
    if (value % 1 == 0) {
      return value.toInt();
    } else {
      return value;
    }
  }

  bool get toBool {
    switch (toLowerCase()) {
      case 'true':
      case 'yes':
      case '1':
        return true;
      case 'false':
      case 'no':
      case '0':
        return false;
      default:
        return false;
    }
  }

  int get toInt {
    return int.tryParse(this) ?? 0;
  }

  String get friendlyText {
    if (isEmpty) return this;
    return capitalize.replaceAll('_', ' ');
  }

  /// File extension for this file.
  String? get extension => split('.').last;

  String get snakeCaseToNormal {
    return replaceAll('_', ' ');
  }

  String padSpace({int padding = 12}) {
    if (length >= padding) return this;

    int totalSpaces = padding - length;
    int leftSpaces = totalSpaces ~/ 2;
    int rightSpaces = totalSpaces - leftSpaces;

    return ' ' * leftSpaces + this + ' ' * rightSpaces;
  }

  String get convertCamelCase {
    // Add a space before each capital letter and convert the whole string to lowercase
    final withSpaces = replaceAllMapped(RegExp('([a-z])([A-Z])'), (Match m) {
      return '${m.group(1)} ${m.group(2)}';
    });

    // Capitalize the first letter of the string and make the rest lowercase
    return withSpaces[0].toUpperCase() + withSpaces.substring(1).toLowerCase();
  }

  String get amount {
    return replaceAll(',', '');
  }

  bool get isValidEmail {
    return RegExp(
      r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b',
    ).hasMatch(this);
  }

  String get toSnakeCase {
    // Replace uppercase letters with _ followed by the lowercase equivalent
    final snakeCase = replaceAllMapped(
      RegExp('[A-Z]'),
      (Match match) => '_${match.group(0)!.toLowerCase()}',
    );

    // Remove leading underscore if present
    return snakeCase.startsWith('_') ? snakeCase.substring(1) : snakeCase;
  }

  String get cleanUrl {
    return endsWith('/') ? substring(0, length - 2) : this;
  }

  String get prefixWith234 {
    if (isEmpty) return this;

    String phone = '+234';
    if (startsWith('0')) {
      phone += replaceFirst('0', '');
    } else {
      phone += this;
    }
    return phone;
  }
}

extension NullableStringExtension on String? {
  bool get hasValue {
    return this?.trim().isNotEmpty == true && this != null;
  }

  String get notAvailable {
    return hasValue ? this! : "N/A";
  }

  String get avatarName {
    if (this == null) return '';
    if (this!.length < 2) {
      return this!;
    }
    return this!.substring(0, 2).toUpperCase();
  }

  String? get fromBool {
    if (this == null || this!.isEmpty) return this;
    final lower = this!.toLowerCase();
    if (lower == 'true') return 'Yes';
    if (lower == 'false') return 'No';
    return this;
  }

  bool? get toNullBool {
    if (this == null) return null;
    switch (this!.toLowerCase()) {
      case 'true':
      case 'yes':
      case '1':
        return true;
      case 'false':
      case 'no':
      case '0':
        return false;
      default:
        return false;
    }
  }

  String get toUrl {
    final uri = this?.trim() ?? '';

    if (uri.isEmpty) return uri;

    if (uri.startsWith(RegExp(r'https?://'))) {
      return uri;
    }

    if (uri.startsWith('www.')) {
      return 'https://$uri';
    }

    return 'https://www.$uri';
  }

  bool get isEmail {
    const String pattern =
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
    return RegExp(pattern).hasMatch(this ?? '');
  }

  bool get isPhoneNumber {
    const String pattern = r'^\+?[0-9]{7,15}$';
    return RegExp(pattern).hasMatch(this ?? '');
  }
}
