// referral_models.dart
import 'dart:convert';

/// Top-level helper
ReferralResponse referralResponseFromJson(String source) =>
    ReferralResponse.fromJson(json.decode(source) as Map<String, dynamic>);

String referralResponseToJson(ReferralResponse data) =>
    json.encode(data.toJson());

class ReferralResponse {
  final String ?referralCode;
  final int? referredUsersCount;
  /// Monetary amounts stored as double, parsed from "100.00" or 100.00
  final double? currentCommission;
  final double ?totalCommission;
  final ReferralLevel ?referralLevel;
  final List<RecentCommission> ?recentCommissions;

  const ReferralResponse({
     this.referralCode,
     this.referredUsersCount,
     this.currentCommission,
     this.totalCommission,
     this.referralLevel,
     this.recentCommissions,
  });

  factory ReferralResponse.fromJson(Map<String, dynamic> json) {
    return ReferralResponse(
      referralCode: json['referral_code'] as String? ?? '',
      referredUsersCount: _asInt(json['referred_users_count']),
      currentCommission: _asDouble(json['current_commission']),
      totalCommission: _asDouble(json['total_commission']),
      referralLevel: ReferralLevel.fromJson(json['referral_level'] as Map<String, dynamic>),
      recentCommissions: (json['recent_commissions'] as List<dynamic>? ?? [])
          .map((e) => RecentCommission.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'referral_code': referralCode,
        'referred_users_count': referredUsersCount,
        // If your API expects strings, keep them formatted:
        'current_commission': _formatMoney(currentCommission!),
        'total_commission': _formatMoney(totalCommission!),
        'referral_level': referralLevel!.toJson(),
        'recent_commissions': recentCommissions!.map((e) => e.toJson()).toList(),
      };

  ReferralResponse copyWith({
    String? referralCode,
    int? referredUsersCount,
    double? currentCommission,
    double? totalCommission,
    ReferralLevel? referralLevel,
    List<RecentCommission>? recentCommissions,
  }) {
    return ReferralResponse(
      referralCode: referralCode ?? this.referralCode,
      referredUsersCount: referredUsersCount ?? this.referredUsersCount,
      currentCommission: currentCommission ?? this.currentCommission,
      totalCommission: totalCommission ?? this.totalCommission,
      referralLevel: referralLevel ?? this.referralLevel,
      recentCommissions: recentCommissions ?? this.recentCommissions,
    );
  }
}

class ReferralLevel {
  final int id;
  final String name; // e.g. "المبتدئ"
  final int minRequired;
  final int maxRequired;
  /// Keep as string to preserve "0.00%" format from API
  final String commissionRate;
  final List<String> features;

  const ReferralLevel({
    required this.id,
    required this.name,
    required this.minRequired,
    required this.maxRequired,
    required this.commissionRate,
    required this.features,
  });

  factory ReferralLevel.fromJson(Map<String, dynamic> json) {
    return ReferralLevel(
      id: _asInt(json['id']),
      name: json['name'] as String? ?? '',
      minRequired: _asInt(json['min_required']),
      maxRequired: _asInt(json['max_required']),
      commissionRate: json['commission_rate'] as String? ?? '0%',
      features: (json['features'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'min_required': minRequired,
        'max_required': maxRequired,
        'commission_rate': commissionRate,
        'features': features,
      };

  /// Optional helper: numeric percent (e.g. "12.5%" -> 12.5)
  double get commissionRatePercent {
    final s = commissionRate.replaceAll('%', '').trim();
    return double.tryParse(s) ?? 0.0;
  }
}

class RecentCommission {
  final int id;
  final String user;
  final double amount;
  final CommissionType type;
  final DateTime createdAt;

  const RecentCommission({
    required this.id,
    required this.user,
    required this.amount,
    required this.type,
    required this.createdAt,
  });

  factory RecentCommission.fromJson(Map<String, dynamic> json) {
    return RecentCommission(
      id: _asInt(json['id']),
      user: json['user'] as String? ?? '',
      amount: _asDouble(json['amount']),
      type: CommissionTypeX.fromString(json['type']),
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'user': user,
        'amount': _formatMoney(amount),
        'type': type.name,
        'created_at': createdAt.toIso8601String().replaceFirst('T', ' ').split('.').first,
      };

  RecentCommission copyWith({
    int? id,
    String? user,
    double? amount,
    CommissionType? type,
    DateTime? createdAt,
  }) {
    return RecentCommission(
      id: id ?? this.id,
      user: user ?? this.user,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

/// Commission types your backend may return (extend as needed)
enum CommissionType { deposit, withdrawal, trade, other }

extension CommissionTypeX on CommissionType {
  static CommissionType fromString(dynamic v) {
    final s = v?.toString().toLowerCase() ?? '';
    switch (s) {
      case 'deposit':
        return CommissionType.deposit;
      case 'withdrawal':
        return CommissionType.withdrawal;
      case 'trade':
        return CommissionType.trade;
      default:
        return CommissionType.other;
    }
  }
}

/// ----------------------
/// Parsing helpers
/// ----------------------
int _asInt(dynamic v) {
  if (v is int) return v;
  if (v is double) return v.toInt();
  return int.tryParse(v?.toString() ?? '') ?? 0;
}

double _asDouble(dynamic v) {
  if (v is num) return v.toDouble();
  return double.tryParse(v?.toString() ?? '') ?? 0.0;
}

String _formatMoney(double v) => v.toStringAsFixed(2);
