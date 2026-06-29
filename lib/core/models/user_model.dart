import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final String subscriptionPlan;
  final int tryOnsUsedToday;
  final int totalTryOns;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.createdAt,
    this.lastLoginAt,
    this.subscriptionPlan = 'free',
    this.tryOnsUsedToday = 0,
    this.totalTryOns = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastLoginAt': lastLoginAt != null ? Timestamp.fromDate(lastLoginAt!) : null,
      'subscriptionPlan': subscriptionPlan,
      'tryOnsUsedToday': tryOnsUsedToday,
      'totalTryOns': totalTryOns,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      photoUrl: map['photoUrl'] as String?,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      lastLoginAt: map['lastLoginAt'] != null
          ? (map['lastLoginAt'] as Timestamp).toDate()
          : null,
      subscriptionPlan: map['subscriptionPlan'] as String? ?? 'free',
      tryOnsUsedToday: map['tryOnsUsedToday'] as int? ?? 0,
      totalTryOns: map['totalTryOns'] as int? ?? 0,
    );
  }

  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? photoUrl,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    String? subscriptionPlan,
    int? tryOnsUsedToday,
    int? totalTryOns,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
      tryOnsUsedToday: tryOnsUsedToday ?? this.tryOnsUsedToday,
      totalTryOns: totalTryOns ?? this.totalTryOns,
    );
  }
}
