class User {
  final int id;
  final String firstName;
  final String surname;
  final String? otherName;
  final String? username;
  final String phoneNumber;
  final String email;
  final String? dob;
  final String? accountNumber;
  final String? accountName;
  final String? bankName;
  final String isNomba;
  final String balance;
  final String accountLevel;
  final String isAccountRestricted;
  final String isWithCard;
  final String? levelTwoKycStatus;
  final String? levelTwoRejectedStatus;
  final String? levelThreeKycStatus;
  final String? levelThreeRejectedStatus;
  final String? passport;
  final String profile;
  final String? gender;
  final String? preBvn;
  final String? bvn;
  final String isBvnVerified;
  final String? address;
  final String? emailVerifiedAt;
  final String view;
  final String isBan;
  final String? referral;
  final String? code;
  final String complete;
  final String? deviceToken;
  final String createdAt;
  final String updatedAt;

  User({
    required this.id,
    required this.firstName,
    required this.surname,
    this.otherName,
    this.username,
    required this.phoneNumber,
    required this.email,
    this.dob,
    this.accountNumber,
    this.accountName,
    this.bankName,
    required this.isNomba,
    required this.balance,
    required this.accountLevel,
    required this.isAccountRestricted,
    required this.isWithCard,
    this.levelTwoKycStatus,
    this.levelTwoRejectedStatus,
    this.levelThreeKycStatus,
    this.levelThreeRejectedStatus,
    this.passport,
    required this.profile,
    this.gender,
    this.preBvn,
    this.bvn,
    required this.isBvnVerified,
    this.address,
    this.emailVerifiedAt,
    required this.view,
    required this.isBan,
    this.referral,
    this.code,
    required this.complete,
    this.deviceToken,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstName: json['first_name'],
      surname: json['surname'],
      otherName: json['other_name'],
      username: json['username'],
      phoneNumber: json['phone_number'],
      email: json['email'],
      dob: json['dob'],
      accountNumber: json['account_number'],
      accountName: json['account_name'],
      bankName: json['bank_name'],
      isNomba: json['is_nomba'],
      balance: json['balance'],
      accountLevel: json['account_level'],
      isAccountRestricted: json['is_account_restricted'],
      isWithCard: json['is_with_card'],
      levelTwoKycStatus: json['level_two_kyc_status'],
      levelTwoRejectedStatus: json['level_two_rejected_status'],
      levelThreeKycStatus: json['level_three_kyc_status'],
      levelThreeRejectedStatus: json['level_three_rejected_status'],
      passport: json['passport'],
      profile: json['profile'],
      gender: json['gender'],
      preBvn: json['pre_bvn'],
      bvn: json['bvn'],
      isBvnVerified: json['is_bvn_verified'],
      address: json['address'],
      emailVerifiedAt: json['email_verified_at'],
      view: json['view'],
      isBan: json['is_ban'],
      referral: json['referral'],
      code: json['code'],
      complete: json['complete'],
      deviceToken: json['device_token'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'surname': surname,
      'other_name': otherName,
      'username': username,
      'phone_number': phoneNumber,
      'email': email,
      'dob': dob,
      'account_number': accountNumber,
      'account_name': accountName,
      'bank_name': bankName,
      'is_nomba': isNomba,
      'balance': balance,
      'account_level': accountLevel,
      'is_account_restricted': isAccountRestricted,
      'is_with_card': isWithCard,
      'level_two_kyc_status': levelTwoKycStatus,
      'level_two_rejected_status': levelTwoRejectedStatus,
      'level_three_kyc_status': levelThreeKycStatus,
      'level_three_rejected_status': levelThreeRejectedStatus,
      'passport': passport,
      'profile': profile,
      'gender': gender,
      'pre_bvn': preBvn,
      'bvn': bvn,
      'is_bvn_verified': isBvnVerified,
      'address': address,
      'email_verified_at': emailVerifiedAt,
      'view': view,
      'is_ban': isBan,
      'referral': referral,
      'code': code,
      'complete': complete,
      'device_token': deviceToken,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
