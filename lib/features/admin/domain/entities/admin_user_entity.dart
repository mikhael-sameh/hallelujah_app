import 'package:equatable/equatable.dart';

class AdminUserEntity extends Equatable {
  final int id;
  final String username;
  final String email;
  final String role;
  final bool isBanned;
  final int? churchId;

  const AdminUserEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
    required this.isBanned,
    this.churchId,
  });

  @override
  List<Object?> get props => [id, username, email, role, isBanned, churchId];
}
