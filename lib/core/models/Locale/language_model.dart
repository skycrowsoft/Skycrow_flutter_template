import 'package:equatable/equatable.dart';

class LanguageModel extends Equatable {
  final String name, code, flag;

  const LanguageModel({required this.name, required this.code, required this.flag});

  @override
  List<Object?> get props => [name, code, flag];
}
