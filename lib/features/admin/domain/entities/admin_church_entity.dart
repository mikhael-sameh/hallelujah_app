import 'package:equatable/equatable.dart';

class AdminChurchEntity extends Equatable {
  final int id;
  final String name;
  final String location;
  final String? description;
  final bool isVerified;
  final int memberCount;

  const AdminChurchEntity({
    required this.id,
    required this.name,
    required this.location,
    this.description,
    required this.isVerified,
    required this.memberCount,
  });

  @override
  List<Object?> get props => [id, name, location, description, isVerified, memberCount];
}
