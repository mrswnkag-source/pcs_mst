class ApiResponse {
  final bool success;
  final String? message;
  final dynamic data;
  final int? statusCode;
  final String? errorCode;

  ApiResponse({
    required this.success,
    this.message,
    this.data,
    this.statusCode,
    this.errorCode,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      // รองรับหลาย field name ที่ Spring Boot มักใช้
      success: json['success'] ?? json['status'] == 'OK' ?? false,
      message: json['message']?.toString(),
      data: json['data'],
      statusCode: json['statusCode'] ?? json['code'],
      errorCode: json['errorCode']?.toString(),
    );
  }
}

/// Model สำหรับ user data ที่ได้กลับมาจาก API
class UserModel {
  final int? userId;
  final int? roleId;
  final String? userName;
  final String? userFname;
  final String? userPosition;
  final String? userEmail;
  final String? userSectCd;
  final String? userLocale;
  final String? token;
  final String? tokenExpired;
  final int? adminFlg;
  final String? userLastLogin;

  UserModel({
    this.userId,
    this.roleId,
    this.userName,
    this.userFname,
    this.userPosition,
    this.userEmail,
    this.userSectCd,
    this.userLocale,
    this.token,
    this.tokenExpired,
    this.adminFlg,
    this.userLastLogin,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // รองรับทั้ง camelCase และ snake_case
    return UserModel(
      userId: json['userId'] ?? json['user_id'],
      roleId: json['roleId'] ?? json['role_id'],
      userName: json['userName'] ?? json['user_name'],
      userFname: json['userFname'] ?? json['user_fname'],
      userPosition: json['userPosition'] ?? json['user_position'],
      userEmail: json['userEmail'] ?? json['user_email'],
      userSectCd: json['userSectCd'] ?? json['user_sect_cd'],
      userLocale: json['userLocale'] ?? json['user_locale'],
      token: json['token'],
      tokenExpired: json['tokenExpired'] ?? json['token_expired'],
      adminFlg: json['adminFlg'] ?? json['admin_flg'],
      userLastLogin: json['userLastLogin'] ?? json['user_last_login'],
    );
  }

  Map<String, dynamic> toMap() => {
        'user_id': userId,
        'role_id': roleId,
        'user_name': userName,
        'user_fname': userFname,
        'user_position': userPosition,
        'user_email': userEmail,
        'user_sect_cd': userSectCd,
        'user_locale': userLocale,
        'token': token,
        'token_expired': tokenExpired,
        'admin_flg': adminFlg,
        'user_last_login': userLastLogin,
      };
}

/// Request body สำหรับ LoginModel ของ Spring Boot
class LoginModel {
  final String userName;
  final String password;

  LoginModel({required this.userName, required this.password});

  Map<String, dynamic> toJson() => {
        'userName': userName,
        'password': password,
      };
}
