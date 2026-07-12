import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final int id;
  final String username;
  final String role;
  final int points;
  final int? churchId;
  final String? imageUrl;

  const ProfileEntity({
    required this.id,
    required this.username,
    required this.role,
    required this.points,
    this.churchId,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [
        id,
        username,
        role,
        points,
        churchId,
        imageUrl,
      ];
}
