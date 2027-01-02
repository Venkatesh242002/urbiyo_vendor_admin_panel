class UserModel {
  final int? id;
  final String? authUserId;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? mobile;
  final dynamic gender;
  final dynamic dateOfBirth;
  final dynamic profileImageUrl;
  final String? kycStatus;
  final String? createdAt;
  final String? updatedAt;

  UserModel({
    this.id,
    this.authUserId,
    this.firstName,
    this.lastName,
    this.email,
    this.mobile,
    this.gender,
    this.dateOfBirth,
    this.profileImageUrl,
    this.kycStatus,
    this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"],
        authUserId: json["authUserId"] == null
            ? null
            : ((String x) => RegExp(
                        r'^[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$')
                    .hasMatch(x)
                ? x
                : throw FormatException('Invalid UUID'))(json["authUserId"]),
        firstName: json["firstName"],
        lastName: json["lastName"],
        email: json["email"],
        mobile: json["mobile"],
        gender: json["gender"],
        dateOfBirth: json["dateOfBirth"],
        profileImageUrl: json["profileImageUrl"],
        kycStatus: json["kycStatus"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "authUserId": authUserId,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "mobile": mobile,
        "gender": gender,
        "dateOfBirth": dateOfBirth,
        "profileImageUrl": profileImageUrl,
        "kycStatus": kycStatus,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
      };
}
