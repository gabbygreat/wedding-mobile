// import 'package:json_annotation/json_annotation.dart';
// import 'package:shared_utils/shared_utils.dart';

// @JsonEnum(alwaysCreate: true)
// enum RegisterSource {
//   standard,
//   google,
//   apple;

//   bool get isStandard => this == standard;

//   bool get isGoogle => this == google;

//   bool get isApple => this == apple;
// }

// @JsonEnum(alwaysCreate: true)
// enum UserType {
//   user,
//   vendor,
//   deliverer;

//   factory UserType.fromApplicationType(ApplicationType type) {
//     return switch (type) {
//       ApplicationType.delivery => UserType.deliverer,
//       ApplicationType.user => UserType.user,
//       ApplicationType.vendor => UserType.vendor,
//     };
//   }
// }
