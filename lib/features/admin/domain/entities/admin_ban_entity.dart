import 'package:equatable/equatable.dart';

class AdminBanEntity extends Equatable {
  final int id;
  final int userId;
  final String username;
  final String reason;
  final String expiresAt;
  final bool isActive;

  const AdminBanEntity({
    required this.id,
    required this.userId,
    required this.username,
    required this.reason,
    required this.expiresAt,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, userId, username, reason, expiresAt, isActive];
}
