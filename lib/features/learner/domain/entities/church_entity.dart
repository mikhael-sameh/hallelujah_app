import 'package:equatable/equatable.dart';

class ChurchEntity extends Equatable {
  final String name;
  final String? imageUrl;

  const ChurchEntity({
    required this.name,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [name, imageUrl];
}
